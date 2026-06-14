import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/food.dart';
import '../../providers/app_providers.dart';
import '../../widgets/food_card.dart';

/// Liste d'aliments : soit d'une categorie, soit d'un statut global
/// (scope = 'allowed' ou 'forbidden'). Filtres par statut inclus.
class FoodListScreen extends ConsumerStatefulWidget {
  final String? categoryId;
  final String? scope;

  const FoodListScreen({super.key, this.categoryId, this.scope});

  @override
  ConsumerState<FoodListScreen> createState() => _FoodListScreenState();
}

class _FoodListScreenState extends ConsumerState<FoodListScreen> {
  String _filter = 'all';

  bool _match(Food f) {
    switch (_filter) {
      case 'allowed':
        return f.authorization == 'allowed';
      case 'occasional':
        return f.status == 'occasional';
      case 'forbidden':
        return f.authorization == 'forbidden';
      case 'caution':
        return f.authorization == 'caution';
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final repoAsync = ref.watch(foodRepositoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: repoAsync.maybeWhen(
          data: (repo) {
            if (widget.categoryId != null) {
              return Text(repo.categoryById(widget.categoryId!)?.name(s.lang) ??
                  s.categories);
            }
            return Text(widget.scope == 'forbidden'
                ? s.shortcutForbidden
                : s.shortcutAllowed);
          },
          orElse: () => Text(s.categories),
        ),
      ),
      body: repoAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (repo) {
          final base = widget.categoryId != null
              ? repo.byCategory(widget.categoryId!)
              : repo.byAuthorization(widget.scope ?? 'allowed');
          final items = base.where(_match).toList();

          return Column(
            children: [
              _FilterBar(
                selected: _filter,
                onSelected: (v) => setState(() => _filter = v),
              ),
              Expanded(
                child: items.isEmpty
                    ? Center(
                        child: Text(
                          s.isAr ? 'لا توجد عناصر' : 'Aucun élément',
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.outline),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (_, i) => FoodCard(food: items[i]),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FilterBar extends ConsumerWidget {
  final String selected;
  final ValueChanged<String> onSelected;

  const _FilterBar({required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final filters = <String, String>{
      'all': s.filterAll,
      'allowed': s.filterAllowed,
      'occasional': s.filterOccasional,
      'forbidden': s.filterForbidden,
      'caution': s.filterCaution,
    };

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          for (final entry in filters.entries)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(entry.value),
                selected: selected == entry.key,
                onSelected: (_) => onSelected(entry.key),
              ),
            ),
        ],
      ),
    );
  }
}
