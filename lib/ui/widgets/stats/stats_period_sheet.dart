import 'package:flutter/material.dart';

import '../../../models/stats/stats_period.dart';

/// A bottom sheet to pick the time range of the stats card.
/// Gives null when it is dismissed.
Future<StatsPeriod?> showStatsPeriodSheet(
  BuildContext context, {
  required StatsPeriod current,
}) {
  return showModalBottomSheet<StatsPeriod>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) {
      final scheme = Theme.of(sheetContext).colorScheme;
      final text = Theme.of(sheetContext).textTheme;
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text('Show stats for', style: text.titleLarge),
            ),
            for (final p in StatsPeriod.values)
              // A little space on both sides of each row.
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: ListTile(
                  selected: p == current,
                  selectedTileColor: scheme.primaryContainer.withValues(
                    alpha: 0.5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  leading: Icon(_icon(p)),
                  title: Text(p.label),
                  subtitle: Text(p.heading),
                  trailing: p == current
                      ? Icon(Icons.check_circle, color: scheme.primary)
                      : null,
                  onTap: () => Navigator.of(sheetContext).pop(p),
                ),
              ),
            const SizedBox(height: 8),
          ],
        ),
      );
    },
  );
}

IconData _icon(StatsPeriod p) => switch (p) {
  StatsPeriod.week => Icons.view_week_outlined,
  StatsPeriod.month => Icons.calendar_view_month_outlined,
  StatsPeriod.year => Icons.calendar_today_outlined,
  StatsPeriod.all => Icons.all_inclusive_rounded,
};
