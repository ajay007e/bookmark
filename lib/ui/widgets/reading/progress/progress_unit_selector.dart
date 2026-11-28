import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';

/// Switches between tracking by pages and by percent.
class ProgressUnitSelector extends StatelessWidget {
  const ProgressUnitSelector({
    super.key,
    required this.unit,
    required this.pagesEnabled,
    required this.onChanged,
  });

  final ProgressUnit unit;
  final bool pagesEnabled; // needs a page count
  final ValueChanged<ProgressUnit> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<ProgressUnit>(
        showSelectedIcon: false,
        segments: [
          ButtonSegment(
            value: ProgressUnit.pages,
            label: const Text('Pages'),
            enabled: pagesEnabled,
          ),
          const ButtonSegment(
            value: ProgressUnit.percent,
            label: Text('Percent'),
          ),
        ],
        selected: {unit},
        onSelectionChanged: (s) => onChanged(s.first),
      ),
    );
  }
}
