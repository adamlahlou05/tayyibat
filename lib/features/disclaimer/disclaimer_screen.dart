import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/app_providers.dart';

class DisclaimerScreen extends ConsumerWidget {
  const DisclaimerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(s.disclaimer)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF7E4E1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF8E2A20)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.health_and_safety,
                    color: Color(0xFF8E2A20)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    s.disclaimer,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8E2A20),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            s.disclaimerBody,
            style: const TextStyle(fontSize: 14.5, height: 1.6),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
