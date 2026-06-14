import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/status_style.dart';
import '../../data/models/food.dart';
import '../../data/repositories/food_repository.dart';
import '../../providers/app_providers.dart';
import '../../widgets/food_image.dart';
import '../../widgets/status_badge.dart';

class FoodDetailScreen extends ConsumerStatefulWidget {
  final String foodId;
  const FoodDetailScreen({super.key, required this.foodId});

  @override
  ConsumerState<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends ConsumerState<FoodDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        ref.read(historyControllerProvider.notifier).addViewed(widget.foodId));
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final repoAsync = ref.watch(foodRepositoryProvider);

    return repoAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (repo) {
        final food = repo.byId(widget.foodId);
        if (food == null) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(s.notFound)),
          );
        }
        return _DetailView(food: food, repo: repo);
      },
    );
  }
}

class _DetailView extends ConsumerWidget {
  final Food food;
  final FoodRepository repo;
  const _DetailView({required this.food, required this.repo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final lang = s.lang;
    final scheme = Theme.of(context).colorScheme;
    final category = repo.categoryById(food.categoryId);
    final isFav = ref.watch(favoritesControllerProvider).contains(food.id);
    final alternatives = repo.resolveAlternatives(food);
    final secondaryName = lang == 'ar' ? food.nameFr : food.nameAr;

    return Scaffold(
      appBar: AppBar(
        title: Text(food.name(lang)),
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            color: isFav ? scheme.error : null,
            tooltip: isFav ? s.removeFavorite : s.addFavorite,
            onPressed: () =>
                ref.read(favoritesControllerProvider.notifier).toggle(food.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Center(
            child: Column(
              children: [
                FoodImage(food: food, category: category, size: 120),
                const SizedBox(height: 14),
                Text(food.name(lang),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(secondaryName,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: scheme.outline)),
                const SizedBox(height: 12),
                StatusBadge(status: food.status, lang: lang),
              ],
            ),
          ),
          const SizedBox(height: 20),

          if (food.medicalWarning) ...[
            _MedicalAlert(text: s.medicalAlert),
            const SizedBox(height: 16),
          ],

          // Categorie + statut "selon le document"
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (category != null)
                _InfoChip(
                    icon: Icons.grid_view, label: category.name(lang)),
              _InfoChip(
                  icon: Icons.verified_outlined, label: s.confidenceValue),
            ],
          ),
          const SizedBox(height: 18),

          _Section(
            title: s.descriptionTitle,
            child: Text(food.description(lang),
                style: const TextStyle(fontSize: 14.5, height: 1.5)),
          ),
          _Section(
            title: s.recommendationTitle,
            child: Text(food.recommendation(lang),
                style: const TextStyle(fontSize: 14.5, height: 1.5)),
          ),

          // Alternatives
          _Section(
            title: s.alternativesTitle,
            child: alternatives.isEmpty
                ? Text(s.noAlternatives,
                    style: TextStyle(fontSize: 14, color: scheme.outline))
                : Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final alt in alternatives)
                        ActionChip(
                          avatar: Icon(
                            statusStyle(alt.status,
                                    Theme.of(context).brightness)
                                .icon,
                            size: 16,
                          ),
                          label: Text(alt.name(lang)),
                          onPressed: () => context.push('/food/${alt.id}'),
                        ),
                    ],
                  ),
          ),

          const SizedBox(height: 8),
          // Source + mise a jour
          _MetaLine(label: s.sourceTitle, value: food.source),
          const SizedBox(height: 4),
          _MetaLine(label: s.updatedTitle, value: food.updatedAt),
          const SizedBox(height: 18),

          // Note documentaire obligatoire
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest.withOpacity(0.4),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, size: 18, color: scheme.outline),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(s.docInlineNote,
                      style: TextStyle(fontSize: 12.5, color: scheme.outline)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: scheme.outline),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  final String label;
  final String value;
  const _MetaLine({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label : ',
            style: TextStyle(
                fontSize: 12.5,
                color: scheme.outline,
                fontWeight: FontWeight.w600)),
        Expanded(
          child: Text(value,
              style: TextStyle(fontSize: 12.5, color: scheme.outline)),
        ),
      ],
    );
  }
}

class _MedicalAlert extends StatelessWidget {
  final String text;
  const _MedicalAlert({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF7E4E1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF8E2A20)),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Color(0xFF8E2A20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text,
                style: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF8E2A20),
                    fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
