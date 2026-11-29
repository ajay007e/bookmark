import 'package:flutter/material.dart';

/// Shows a spinner that cannot be dismissed. Close it when the work is done
/// with `Navigator.of(context, rootNavigator: true).pop()`.
void showBlockingSpinner(BuildContext context) {
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const PopScope(
      canPop: false,
      child: Center(child: CircularProgressIndicator()),
    ),
  );
}
