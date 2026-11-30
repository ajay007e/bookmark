import 'package:flutter/material.dart';

import '../../../data/database/app_database.dart';

/// A sheet for one item of a list. true = remove it from the list.
Future<bool> askRemoveFromList(BuildContext context, MediaItem item) async {
  final remove = await showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.remove_circle_outline),
            title: const Text('Remove from this list'),
            subtitle: const Text('It stays in your library'),
            onTap: () => Navigator.of(sheetContext).pop(true),
          ),
        ],
      ),
    ),
  );
  return remove ?? false;
}
