import 'package:flutter/material.dart';

import '../../../../core/format.dart';
import '../../../../models/stats/stats_filter.dart';
import '../../../../models/stats/stats_period.dart';
import '../../../../models/stats/stats_summary.dart';
import 'activity_bar_chart.dart';
import 'stats_section_card.dart';

/// The activity chart with the busiest day under it.
class ActivityCard extends StatelessWidget {
  const ActivityCard({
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
    final text = Theme.of(context).textTheme;
    final isBooks = filter == StatsFilter.books;

    final unit = switch (period) {
      StatsPeriod.week || StatsPeriod.month => 'by day',
      StatsPeriod.year => 'by month',
      StatsPeriod.all => 'by year',
    };

    return StatsSectionCard(
      title: 'Activity',
      subtitle: '${isBooks ? 'Pages read' : 'Watch time'} $unit',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ActivityBarChart(bars: s.bars),
          if (s.busiestDay != null) ...[
            const SizedBox(height: 12),
            Text(
              'Busiest day: ${formatDay(s.busiestDay!)} · '
              '${isBooks ? '${s.busiestValue} pages' : formatMinutes(s.busiestValue)}',
              style: text.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}
