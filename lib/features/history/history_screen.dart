import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';
import '../../widgets/food_card.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  Future<void> _confirmClear(BuildContext context, WidgetRef ref) async {
    final s = ref.read(stringsProvider);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(s.clearHistoryConfirm),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(s.cancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true), child: Text(s.clear)),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(historyControllerProvider.notifier).clear();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final repoAsync = ref.watch(foodRepositoryProvider);
    final history = ref.watch(historyControllerProvider);
    final scheme = Theme.of(context).colorScheme;
    final isEmpty = history.viewed.isEmpty && history.searches.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: Text(s.history),
        actions: [
          if (!isEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: s.clearHistory,
              onPressed: () => _confirmClear(context, ref),
            ),
        ],
      ),
      body: repoAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (repo) {
          if (isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.history,
                        size: 48, color: scheme.outlineVariant),
                    const SizedBox(height: 12),
                    Text(s.historyEmpty,
                        style: TextStyle(color: scheme.outline, fontSize: 15)),
                  ],
                ),
              ),
            );
          }

          final viewed = repo.byIds(history.viewed);

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              if (history.searches.isNotEmpty) ...[
                Text(s.recentSearches,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final q in history.searches)
                      Chip(
                        avatar: const Icon(Icons.search, size: 16),
                        label: Text(q),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
              if (viewed.isNotEmpty) ...[
                Text(s.recentlyViewed,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                for (final f in viewed) ...[
                  FoodCard(food: f),
                  const SizedBox(height: 10),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}
