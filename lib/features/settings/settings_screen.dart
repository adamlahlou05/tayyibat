import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/app_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final lang = ref.watch(langProvider);
    final themeMode = ref.watch(themeControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(s.settings)),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          _SectionTitle(s.language),
          RadioListTile<String>(
            value: 'fr',
            groupValue: lang,
            onChanged: (v) =>
                ref.read(localeControllerProvider.notifier).set(v!),
            title: const Text('Français'),
          ),
          RadioListTile<String>(
            value: 'ar',
            groupValue: lang,
            onChanged: (v) =>
                ref.read(localeControllerProvider.notifier).set(v!),
            title: const Text('العربية'),
          ),
          const Divider(height: 24),

          _SectionTitle(s.theme),
          RadioListTile<ThemeMode>(
            value: ThemeMode.system,
            groupValue: themeMode,
            onChanged: (v) =>
                ref.read(themeControllerProvider.notifier).set(v!),
            title: Text(s.themeSystem),
          ),
          RadioListTile<ThemeMode>(
            value: ThemeMode.light,
            groupValue: themeMode,
            onChanged: (v) =>
                ref.read(themeControllerProvider.notifier).set(v!),
            title: Text(s.themeLight),
          ),
          RadioListTile<ThemeMode>(
            value: ThemeMode.dark,
            groupValue: themeMode,
            onChanged: (v) =>
                ref.read(themeControllerProvider.notifier).set(v!),
            title: Text(s.themeDark),
          ),
          const Divider(height: 24),

          _SectionTitle(s.data),
          ListTile(
            leading: const Icon(Icons.history),
            title: Text(s.clearHistory),
            onTap: () => _confirm(
              context,
              ref,
              s.clearHistoryConfirm,
              () => ref.read(historyControllerProvider.notifier).clear(),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.favorite_border),
            title: Text(s.clearFavorites),
            onTap: () => _confirm(
              context,
              ref,
              s.clearFavoritesConfirm,
              () => ref.read(favoritesControllerProvider.notifier).clear(),
            ),
          ),
          const Divider(height: 24),

          _SectionTitle(s.about),
          ListTile(
            leading: const Icon(Icons.health_and_safety_outlined),
            title: Text(s.disclaimer),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/disclaimer'),
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(s.about),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/about'),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text('${s.version} 1.0.0',
                style: TextStyle(
                    color: Theme.of(context).colorScheme.outline,
                    fontSize: 12)),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Future<void> _confirm(
    BuildContext context,
    WidgetRef ref,
    String message,
    Future<void> Function() action,
  ) async {
    final s = ref.read(stringsProvider);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(s.cancel)),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true), child: Text(s.clear)),
        ],
      ),
    );
    if (ok == true) await action();
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
