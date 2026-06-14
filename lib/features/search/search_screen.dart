import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';
import '../../widgets/food_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _runFromText(String text) {
    setState(() => _query = text);
  }

  void _saveSearch() {
    ref.read(historyControllerProvider.notifier).addSearch(_query);
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final repoAsync = ref.watch(foodRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: Text(s.search)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _controller,
              autofocus: false,
              textInputAction: TextInputAction.search,
              onChanged: _runFromText,
              onSubmitted: (_) => _saveSearch(),
              decoration: InputDecoration(
                hintText: s.searchHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _controller.clear();
                          _runFromText('');
                        },
                      ),
              ),
            ),
          ),
          Expanded(
            child: repoAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('$e')),
              data: (repo) {
                if (_query.trim().isEmpty) {
                  return _RecentSearches(
                    onPick: (q) {
                      _controller.text = q;
                      _controller.selection = TextSelection.collapsed(
                          offset: q.length);
                      _runFromText(q);
                    },
                  );
                }
                final results = repo.search(_query);
                if (results.isEmpty) {
                  return _EmptyResult(message: s.notFound);
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: results.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, i) => FoodCard(food: results[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentSearches extends ConsumerWidget {
  final ValueChanged<String> onPick;
  const _RecentSearches({required this.onPick});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final searches = ref.watch(historyControllerProvider).searches;
    final scheme = Theme.of(context).colorScheme;

    if (searches.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.search, size: 48, color: scheme.outlineVariant),
              const SizedBox(height: 12),
              Text(s.searchPrompt,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: scheme.outline)),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(s.recentSearches,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final q in searches)
              ActionChip(
                avatar: const Icon(Icons.history, size: 16),
                label: Text(q),
                onPressed: () => onPick(q),
              ),
          ],
        ),
      ],
    );
  }
}

class _EmptyResult extends StatelessWidget {
  final String message;
  const _EmptyResult({required this.message});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.help_outline, size: 48, color: scheme.outlineVariant),
            const SizedBox(height: 12),
            Text(message,
                textAlign: TextAlign.center,
                style: TextStyle(color: scheme.outline, fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
