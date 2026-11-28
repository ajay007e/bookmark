import 'package:flutter/material.dart';

import '../../../../models/reading/drop_reasons.dart';

/// Chips for why a book was not completed. "Other" shows a text box.
class DropReasonPicker extends StatelessWidget {
  const DropReasonPicker({
    super.key,
    required this.choice,
    required this.customController,
    required this.onChanged,
  });

  final String? choice; // a fixed reason, "Other", or null for no reason
  final TextEditingController customController;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Why did you stop?', style: text.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final r in [...dropReasons, otherReason])
              ChoiceChip(
                label: Text(r),
                selected: choice == r,
                onSelected: (on) => onChanged(on ? r : null),
              ),
          ],
        ),
        if (choice == otherReason) ...[
          const SizedBox(height: 12),
          TextField(
            controller: customController,
            maxLength: 80,
            decoration: const InputDecoration(
              hintText: 'Your reason',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ],
    );
  }
}
