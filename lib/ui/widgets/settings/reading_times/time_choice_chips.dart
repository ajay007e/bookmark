import 'package:flutter/material.dart';

/// Chips to pick one length of time.
class TimeChoiceChips extends StatelessWidget {
  const TimeChoiceChips({
    super.key,
    required this.choices,
    required this.labelOf,
    required this.selected,
    required this.onSelected,
  });

  final List<int> choices;
  final String Function(int value) labelOf;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final value in choices)
          ChoiceChip(
            label: Text(labelOf(value)),
            selected: selected == value,
            onSelected: (_) => onSelected(value),
          ),
      ],
    );
  }
}
