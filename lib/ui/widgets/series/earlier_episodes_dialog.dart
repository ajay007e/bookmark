import 'package:flutter/material.dart';

/// Asks whether to tick the [earlierCount] older episodes too.
/// true = yes, false = only the [targetCount] picked ones, null = cancelled.
Future<bool?> askMarkEarlier(
  BuildContext context, {
  required int earlierCount,
  required int targetCount,
}) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Mark earlier episodes too?'),
      content: Text(
        '$earlierCount earlier episode${earlierCount == 1 ? ' is' : 's are'} not marked as watched yet.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(targetCount == 1 ? 'Just this one' : 'Just these'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: const Text('Mark earlier too'),
        ),
      ],
    ),
  );
}
