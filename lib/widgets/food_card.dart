import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/models/food.dart';
import '../providers/app_providers.dart';
import 'food_image.dart';
import 'status_badge.dart';

/// Carte d'un aliment dans une liste. Tap -> fiche detaillee.
class FoodCard extends ConsumerWidget {
  final Food food;
  const FoodCard({super.key, required this.food});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final repo = ref.watch(foodRepositoryProvider).valueOrNull;
    final category = repo?.categoryById(food.categoryId);
    final isFav = ref.watch(favoritesControllerProvider).contains(food.id);
    final scheme = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant.withOpacity(0.5)),
      ),
      child: InkWell(
        onTap: () => context.push('/food/${food.id}'),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              FoodImage(food: food, category: category),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      food.name(s.lang),
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    StatusBadge(status: food.status, lang: s.lang, small: true),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                color: isFav ? scheme.error : scheme.outline,
                onPressed: () =>
                    ref.read(favoritesControllerProvider.notifier).toggle(food.id),
                tooltip: isFav ? s.removeFavorite : s.addFavorite,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
