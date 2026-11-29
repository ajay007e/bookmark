import 'package:flutter/material.dart';

import 'dialog_actions.dart';

/// Asks a yes or no question. false when cancelled or dismissed.
Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String yes = 'Yes',
}) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: dialogActions(
        ctx,
        confirmLabel: yes,
        onConfirm: () => Navigator.of(ctx).pop(true),
      ),
    ),
  );
  return ok ?? false;
}
