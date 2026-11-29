import 'package:flutter/material.dart';

import '../../../../core/format.dart';

/// Chips to pick one number of minutes.
class MinuteChoiceChips extends StatelessWidget {
  const MinuteChoiceChips({
    super.key,
    required this.choices,
    required this.selected,
    required this.onSelected,
  });

  final List<int> choices;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final m in choices)
          ChoiceChip(
            label: Text(minutesLabel(m)),
            selected: selected == m,
            onSelected: (_) => onSelected(m),
          ),
      ],
    );
  }
}
