import 'package:flutter/material.dart';

/// The menu of a list page: rename or delete.
class ListMenuButton extends StatelessWidget {
  const ListMenuButton({
    super.key,
    required this.onRename,
    required this.onDelete,
  });

  final VoidCallback onRename;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (v) {
        if (v == 'rename') onRename();
        if (v == 'delete') onDelete();
      },
      itemBuilder: (_) => const [
        PopupMenuItem(value: 'rename', child: Text('Rename list')),
        PopupMenuItem(value: 'delete', child: Text('Delete list')),
      ],
    );
  }
}
