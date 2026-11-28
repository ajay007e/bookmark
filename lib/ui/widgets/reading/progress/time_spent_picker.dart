import 'package:flutter/material.dart';

const _timeChoices = <int?>[null, 15, 30, 45, 60, 90];

/// Optional chips for how long the reader spent.
class TimeSpentPicker extends StatelessWidget {
  const TimeSpentPicker({super.key, this.minutes, required this.onChanged});

  final int? minutes; // null = none
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Time spent (optional)', style: text.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final m in _timeChoices)
              ChoiceChip(
                label: Text(m == null ? 'None' : '$m min'),
                selected: minutes == m,
                onSelected: (_) => onChanged(m),
              ),
          ],
        ),
      ],
    );
  }
}
