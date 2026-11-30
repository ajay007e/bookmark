import 'package:flutter/material.dart';

import '../../../../models/stats/stats_period.dart';

/// Week, Month, Year and All time as chips of equal width.
class StatsPeriodChips extends StatelessWidget {
  const StatsPeriodChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final StatsPeriod selected;
  final ValueChanged<StatsPeriod> onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (var i = 0; i < StatsPeriod.values.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(
              child: ChoiceChip(
                showCheckmark: false,
                padding: EdgeInsets.zero,
                labelPadding: EdgeInsets.zero,
                label: Center(child: Text(StatsPeriod.values[i].label)),
                selected: StatsPeriod.values[i] == selected,
                onSelected: (_) => onSelected(StatsPeriod.values[i]),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
