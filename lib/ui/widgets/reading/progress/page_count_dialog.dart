import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../common/dialogs/dialog_actions.dart';

/// Asks for the total number of pages. Closes with the number.
class PageCountDialog extends StatefulWidget {
  const PageCountDialog({super.key, this.initial});

  final int? initial;

  @override
  State<PageCountDialog> createState() => _PageCountDialogState();
}

class _PageCountDialogState extends State<PageCountDialog> {
  late final _controller = TextEditingController(
    text: widget.initial?.toString() ?? '',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final n = int.tryParse(_controller.text);
    if (n != null && n > 0) Navigator.of(context).pop(n);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Total pages'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(5),
        ],
        decoration: const InputDecoration(
          hintText: 'Pages in your edition',
          border: OutlineInputBorder(),
        ),
        onSubmitted: (_) => _save(),
      ),
      actions: dialogActions(context, confirmLabel: 'Save', onConfirm: _save),
    );
  }
}
