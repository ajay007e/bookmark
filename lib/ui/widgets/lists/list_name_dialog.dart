import 'package:flutter/material.dart';

import '../common/dialogs/dialog_actions.dart';

/// Asks for a list name. Returns null when cancelled.
Future<String?> askListName(
  BuildContext context, {
  String title = 'New list',
  String confirm = 'Create',
  String initial = '',
}) => showDialog<String>(
  context: context,
  builder: (_) =>
      _ListNameDialog(title: title, confirm: confirm, initial: initial),
);

class _ListNameDialog extends StatefulWidget {
  const _ListNameDialog({
    required this.title,
    required this.confirm,
    required this.initial,
  });

  final String title;
  final String confirm;
  final String initial;

  @override
  State<_ListNameDialog> createState() => _ListNameDialogState();
}

class _ListNameDialogState extends State<_ListNameDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _done() => Navigator.of(context).pop(_controller.text);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 40,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _done(),
        decoration: const InputDecoration(hintText: 'List name'),
      ),
      actions: dialogActions(
        context,
        confirmLabel: widget.confirm,
        onConfirm: _done,
      ),
    );
  }
}
