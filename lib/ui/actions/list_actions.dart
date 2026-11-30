import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/database/app_database.dart';
import '../../providers/core/database_provider.dart';
import '../widgets/common/dialogs/confirm_dialog.dart';
import '../widgets/lists/list_name_dialog.dart';
import '../widgets/lists/remove_from_list_sheet.dart';

void _showNameTaken(ScaffoldMessengerState messenger) {
  messenger.showSnackBar(
    const SnackBar(content: Text('Enter a name that is not already used.')),
  );
}

/// Asks for a name and creates the list. Returns the new id, or null.
Future<int?> createListFlow(BuildContext context, WidgetRef ref) async {
  final db = ref.read(databaseProvider);
  final messenger = ScaffoldMessenger.of(context);
  final name = await askListName(context);
  if (name == null) return null;
  final id = await db.createList(name);
  if (id == null) _showNameTaken(messenger);
  return id;
}

/// Asks for a new name and renames the list.
Future<void> renameListFlow(
  BuildContext context,
  WidgetRef ref,
  UserList list,
) async {
  final db = ref.read(databaseProvider);
  final messenger = ScaffoldMessenger.of(context);
  final name = await askListName(
    context,
    title: 'Rename list',
    confirm: 'Save',
    initial: list.name,
  );
  if (name == null) return;
  final ok = await db.renameList(list.id, name);
  if (!ok) _showNameTaken(messenger);
}

/// Asks first, then leaves the list page and deletes the list.
Future<void> deleteListFlow(
  BuildContext context,
  WidgetRef ref,
  UserList list,
) async {
  final db = ref.read(databaseProvider);
  final router = GoRouter.of(context);
  final ok = await confirmDialog(
    context,
    title: 'Delete this list?',
    message: '"${list.name}" will be deleted. The items stay in your library.',
    yes: 'Delete',
  );
  if (!ok) return;
  router.pop();
  await db.deleteList(list.id);
}

/// Offers to take [item] out of the list, with an Undo.
Future<void> removeFromListFlow(
  BuildContext context,
  WidgetRef ref, {
  required int listId,
  required MediaItem item,
}) async {
  final db = ref.read(databaseProvider);
  final messenger = ScaffoldMessenger.of(context);
  if (!await askRemoveFromList(context, item)) return;
  await db.setInList(listId, item.id, false);
  messenger.showSnackBar(
    SnackBar(
      content: Text('Removed "${item.title}"'),
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () => db.setInList(listId, item.id, true),
      ),
    ),
  );
}
