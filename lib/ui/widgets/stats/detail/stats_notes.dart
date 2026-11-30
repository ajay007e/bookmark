import 'package:flutter/material.dart';

/// What the numbers on the Stats page include.
class StatsNotes extends StatelessWidget {
  const StatsNotes({super.key, required this.isBooks});

  final bool isBooks;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final style = Theme.of(
      context,
    ).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Counts only what you marked as watched or read now. "Earlier" entries, '
          'and anything marked before the history feature existed, are not included.',
          style: style,
        ),
        if (isBooks) ...[
          const SizedBox(height: 8),
          Text(
            'Books with no page count count for reading days, streaks and time, '
            'but not for pages. Streaks use your whole reading history.',
            style: style,
          ),
        ],
      ],
    );
  }
}
