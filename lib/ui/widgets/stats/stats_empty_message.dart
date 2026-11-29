import 'package:flutter/material.dart';

/// Shown on the stats card when the period has nothing watched or read.
class StatsEmptyMessage extends StatelessWidget {
  const StatsEmptyMessage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final on = scheme.onPrimaryContainer;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.insights_rounded, size: 36, color: on),
          const SizedBox(height: 12),
          Text(
            'Mark something as watched or read and your stats appear here.',
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: on),
          ),
        ],
      ),
    );
  }
}
