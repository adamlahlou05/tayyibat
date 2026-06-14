import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../data/repositories/food_repository.dart';
import '../../providers/app_providers.dart';
import '../../widgets/category_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final repoAsync = ref.watch(foodRepositoryProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.homeTitle,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            Text(s.tagline,
                style: TextStyle(fontSize: 12, color: scheme.outline)),
          ],
        ),
        actions: const [
          _LangToggle(),
          SizedBox(width: 8),
        ],
      ),
      body: repoAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text('Erreur de chargement des données.\n$e',
              textAlign: TextAlign.center),
        )),
        data: (repo) => _HomeBody(repo: repo),
      ),
    );
  }
}

class _HomeBody extends ConsumerWidget {
  final FoodRepository repo;
  const _HomeBody({required this.repo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        // Barre de recherche (ouvre l'onglet recherche)
        InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => context.go('/search'),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: Theme.of(context)
                      .colorScheme
                      .outlineVariant
                      .withOpacity(0.6)),
            ),
            child: Row(
              children: [
                Icon(Icons.search,
                    color: Theme.of(context).colorScheme.outline),
                const SizedBox(width: 10),
                Text(s.searchHint,
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.outline,
                        fontSize: 15)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Bandeau d'avertissement sante (discret)
        _HealthBanner(text: s.healthBannerShort),
        const SizedBox(height: 16),

        // Acces rapide
        Text(s.quickAccess,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Row(
          children: [
            _QuickTile(
              icon: Icons.check_circle_outline,
              label: s.shortcutAllowed,
              color: AppColors.green,
              onTap: () => context.push('/allowed'),
            ),
            const SizedBox(width: 10),
            _QuickTile(
              icon: Icons.do_not_disturb_on_outlined,
              label: s.shortcutForbidden,
              color: const Color(0xFF8E2A20),
              onTap: () => context.push('/forbidden'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _QuickTile(
              icon: Icons.favorite_border,
              label: s.favorites,
              color: AppColors.honey,
              onTap: () => context.go('/favorites'),
            ),
            const SizedBox(width: 10),
            _QuickTile(
              icon: Icons.history,
              label: s.history,
              color: Theme.of(context).colorScheme.outline,
              onTap: () => context.push('/history'),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Categories
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(s.categories,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            TextButton(
              onPressed: () => context.go('/categories'),
              child: Text(s.seeAll),
            ),
          ],
        ),
        const SizedBox(height: 4),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: repo.categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, i) {
            final cat = repo.categories[i];
            return CategoryCard(
              category: cat,
              count: repo.countByCategory(cat.id),
            );
          },
        ),
        const SizedBox(height: 20),

        // Les 6 regles du document
        _RulesCard(title: s.rulesTitle, rules: s.rules),
      ],
    );
  }
}

class _HealthBanner extends StatelessWidget {
  final String text;
  const _HealthBanner({required this.text});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => context.push('/disclaimer'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFFBF1D9),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.info_outline, size: 18, color: Color(0xFF8A6314)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(text,
                  style: const TextStyle(
                      fontSize: 12.5, color: Color(0xFF8A6314))),
            ),
            const Icon(Icons.chevron_right, size: 18, color: Color(0xFF8A6314)),
          ],
        ),
      ),
    );
  }
}

class _QuickTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Material(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border:
                  Border.all(color: scheme.outlineVariant.withOpacity(0.6)),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 19, color: color),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(label,
                      style: const TextStyle(
                          fontSize: 13.5, fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RulesCard extends StatelessWidget {
  final String title;
  final List<String> rules;
  const _RulesCard({required this.title, required this.rules});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          for (final r in rules)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle,
                      size: 18, color: AppColors.green),
                  const SizedBox(width: 8),
                  Expanded(child: Text(r, style: const TextStyle(fontSize: 13.5))),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Bascule rapide FR / العربية.
class _LangToggle extends ConsumerWidget {
  const _LangToggle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(langProvider);
    final scheme = Theme.of(context).colorScheme;

    Widget seg(String label, String code) {
      final active = lang == code;
      return GestureDetector(
        onTap: () => ref.read(localeControllerProvider.notifier).set(code),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: active ? scheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: active ? scheme.onPrimary : scheme.outline,
            ),
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withOpacity(0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [seg('FR', 'fr'), seg('ع', 'ar')],
      ),
    );
  }
}
