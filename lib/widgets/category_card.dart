import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_colors.dart';
import '../core/utils/category_icon.dart';
import '../data/models/food_category.dart';
import '../providers/app_providers.dart';

/// Carte d'une categorie (icone + nom + nombre d'aliments).
class CategoryCard extends ConsumerWidget {
  final FoodCategory category;
  final int count;

  const CategoryCard({super.key, required this.category, required this.count});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final scheme = Theme.of(context).colorScheme;

    final accent = switch (category.group) {
      'forbidden' => const Color(0xFF8E2A20),
      'caution' => const Color(0xFFA8530A),
      _ => AppColors.green,
    };
    final tint = accent.withOpacity(0.12);

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant.withOpacity(0.5)),
      ),
      child: InkWell(
        onTap: () => context.push('/category/${category.id}'),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: tint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(categoryIconData(category.icon),
                    color: accent, size: 22),
              ),
              const SizedBox(height: 10),
              Text(
                category.name(s.lang),
                style:
                    const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                s.foodsCount(count),
                style: TextStyle(fontSize: 12, color: scheme.outline),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
