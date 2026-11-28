import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../providers/core/database_provider.dart';
import '../widgets/lists/list_name_dialog.dart';

/// Asks for a name and creates the list. Returns the new id, or null.
Future<int?> createListFlow(BuildContext context, WidgetRef ref) async {
  final db = ref.read(databaseProvider);
  final messenger = ScaffoldMessenger.of(context);
  final name = await askListName(context);
  if (name == null) return null;
  final id = await db.createList(name);
  if (id == null) {
    messenger.showSnackBar(
      const SnackBar(content: Text('Enter a name that is not already used.')),
    );
  }
  return id;
}
