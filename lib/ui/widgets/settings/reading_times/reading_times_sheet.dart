import 'package:flutter/material.dart';

import '../../../../core/format.dart';
import '../../../../models/reading_settings.dart';
import '../../common/sheets/sheet_actions.dart';
import 'time_choice_chips.dart';

/// A bottom sheet to pick the check-in timing of reading sessions.
/// Gives null when it is cancelled.
Future<ReadingSettings?> askReadingTimes(
  BuildContext context,
  ReadingSettings initial,
) {
  return showModalBottomSheet<ReadingSettings>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _ReadingTimesSheet(initial: initial),
  );
}

class _ReadingTimesSheet extends StatefulWidget {
  const _ReadingTimesSheet({required this.initial});

  final ReadingSettings initial;

  @override
  State<_ReadingTimesSheet> createState() => _ReadingTimesSheetState();
}

class _ReadingTimesSheetState extends State<_ReadingTimesSheet> {
  late int _checkIn = widget.initial.checkInMinutes;
  late int _answer = widget.initial.answerSeconds;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Check-in timing', style: text.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Applies to the next reading session.',
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            Text('Check-in every', style: text.titleSmall),
            const SizedBox(height: 8),
            TimeChoiceChips(
              choices: checkInChoices,
              labelOf: minutesLabel,
              selected: _checkIn,
              onSelected: (m) => setState(() => _checkIn = m),
            ),
            const SizedBox(height: 20),
            Text('Time to answer', style: text.titleSmall),
            const SizedBox(height: 8),
            TimeChoiceChips(
              choices: answerChoices,
              labelOf: secondsLabel,
              selected: _answer,
              onSelected: (m) => setState(() => _answer = m),
            ),
            const SizedBox(height: 24),
            SheetActions(
              confirmLabel: 'Save',
              onConfirm: () => Navigator.of(context).pop(
                ReadingSettings(
                  checkInMinutes: _checkIn,
                  answerSeconds: _answer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
