import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../theme/accent_options.dart';
import '../../../theme/accent_provider.dart';
import 'accent_swatch.dart';

/// One scrollable row of colour circles. Tap one to change the accent colour.
class AccentPicker extends ConsumerWidget {
  const AccentPicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(accentProvider);
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text('Accent colour', style: text.titleMedium),
                const Spacer(),
                Text(selected.name, style: text.bodyMedium),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // A horizontal list never wraps onto a new line, it scrolls sideways.
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: accentOptions.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                final option = accentOptions[i];

                return AccentSwatch(
                  option: option,
                  selected: option.id == selected.id,
                  onTap: () => ref.read(accentProvider.notifier).set(option),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
