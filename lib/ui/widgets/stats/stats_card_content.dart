import 'package:flutter/material.dart';

import '../../../core/format.dart';
import '../../../models/stats/stat_entries.dart';
import '../../../models/stats/stats_period.dart';
import 'stat_count.dart';
import 'stats_empty_message.dart';

/// The inside of the stats card: total watch time, then the counts.
class StatsCardContent extends StatelessWidget {
  const StatsCardContent({
    super.key,
    required this.period,
    required this.stats,
  });

  final StatsPeriod period;
  final WatchStats stats;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final on = scheme.onPrimaryContainer;

    if (stats.movies + stats.episodes + stats.books == 0) {
      return const StatsEmptyMessage();
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          period.heading.toUpperCase(),
          style: text.labelSmall?.copyWith(
            color: on,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          formatMinutes(stats.minutes),
          style: text.displaySmall?.copyWith(
            color: on,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
          ),
        ),
        Text('watch time', style: text.bodyMedium?.copyWith(color: on)),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: StatCount(value: stats.movies, label: 'Movies', color: on),
            ),
            Expanded(
              child: StatCount(
                value: stats.episodes,
                label: 'Episodes',
                color: on,
              ),
            ),
            Expanded(
              child: StatCount(value: stats.books, label: 'Books', color: on),
            ),
          ],
        ),
      ],
    );
  }
}
