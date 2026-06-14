import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(s.about)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.green.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child:
                      const Icon(Icons.eco, size: 36, color: AppColors.green),
                ),
                const SizedBox(height: 12),
                Text(s.homeTitle,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w600)),
                Text('${s.version} 1.0.0',
                    style: TextStyle(color: scheme.outline, fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(height: 24),

          Text(s.aboutPhilosophyTitle,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          for (final p in s.aboutPhilosophy)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.circle, size: 7, color: AppColors.green),
                  const SizedBox(width: 10),
                  Expanded(
                      child: Text(p,
                          style: const TextStyle(fontSize: 14.5, height: 1.5))),
                ],
              ),
            ),
          const SizedBox(height: 16),

          Text(s.aboutOriginTitle,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(s.aboutOrigin,
              style: const TextStyle(fontSize: 14.5, height: 1.6)),
          const SizedBox(height: 20),

          FilledButton.tonalIcon(
            onPressed: () => context.push('/disclaimer'),
            icon: const Icon(Icons.health_and_safety_outlined),
            label: Text(s.disclaimer),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
