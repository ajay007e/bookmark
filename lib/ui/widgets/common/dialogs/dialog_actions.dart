import 'package:flutter/material.dart';

/// The Cancel and confirm buttons of a dialog.
List<Widget> dialogActions(
  BuildContext context, {
  required String confirmLabel,
  required VoidCallback onConfirm,
}) => [
  TextButton(
    onPressed: () => Navigator.of(context).pop(),
    child: const Text('Cancel'),
  ),
  FilledButton(onPressed: onConfirm, child: Text(confirmLabel)),
];
