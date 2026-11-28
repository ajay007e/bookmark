import 'package:flutter/material.dart';

/// The Cancel and confirm buttons at the bottom of a sheet.
class SheetActions extends StatelessWidget {
  const SheetActions({
    super.key,
    required this.confirmLabel,
    required this.onConfirm,
  });

  final String confirmLabel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton(
            onPressed: onConfirm,
            child: Text(confirmLabel),
          ),
        ),
      ],
    );
  }
}
