import 'package:flutter/material.dart';

/// The card that creates a new list.
class NewListCard extends StatelessWidget {
  const NewListCard({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_rounded, size: 36, color: scheme.primary),
            const SizedBox(height: 6),
            Text(
              'New list',
              style: text.titleSmall?.copyWith(color: scheme.primary),
            ),
          ],
        ),
      ),
    );
  }
}
