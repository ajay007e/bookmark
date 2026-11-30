import 'package:flutter/material.dart';

import '../../../../core/format.dart';
import '../../../../models/stats/stats_filter.dart';
import '../../../../models/stats/stats_period.dart';
import '../../../../models/stats/stats_summary.dart';

/// The large card with the main number: watch time, or books read.
class StatsHeadline extends StatelessWidget {
  const StatsHeadline({
    super.key,
    required this.summary,
    required this.filter,
    required this.period,
  });

  final StatsSummary summary;
  final StatsFilter filter;
  final StatsPeriod period;

  @override
  Widget build(BuildContext context) {
    final s = summary;
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final on = scheme.onPrimaryContainer;
    final isBooks = filter == StatsFilter.books;

    final big = isBooks ? '${s.books}' : formatMinutes(s.minutes);
    final caption = isBooks
        ? (s.books == 1 ? 'book read' : 'books read')
        : 'watch time';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [scheme.primaryContainer, scheme.tertiaryContainer],
        ),
      ),
      child: !s.hasActivity
          ? Text(
              'Nothing counted for ${period.heading.toLowerCase()} yet. '
              'Mark something as watched or read now and it shows up here.',
              style: text.bodyMedium?.copyWith(color: on),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${filter.label} · ${period.heading}'.toUpperCase(),
                  style: text.labelSmall?.copyWith(
                    color: on,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  big,
                  style: text.displayMedium?.copyWith(
                    color: on,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1,
                  ),
                ),
                Text(caption, style: text.bodyMedium?.copyWith(color: on)),
              ],
            ),
    );
  }
}
