import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';
import '../../widgets/category_card.dart';

class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final repoAsync = ref.watch(foodRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: Text(s.categories)),
      body: repoAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (repo) => GridView.builder(
          padding: const EdgeInsets.all(16),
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
      ),
    );
  }
}
