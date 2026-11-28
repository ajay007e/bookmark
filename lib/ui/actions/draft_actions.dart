import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../models/labels.dart';
import '../../providers/core/database_provider.dart';
import '../../providers/core/repository_provider.dart';
import '../../providers/draft/draft_item.dart';

// What the tick does for an item that is not in the library yet.

/// Adds it to Want and says so. Gives false when it could not be added.
Future<bool> addDraftToWant(
  WidgetRef ref,
  MediaItem item,
  ScaffoldMessengerState messenger,
) async {
  final label = statusLabel(item.type, Status.want);
  try {
    await ref.read(repositoryProvider).add(resultFromDraft(item), Status.want);
    messenger.showSnackBar(
      SnackBar(content: Text('Added "${item.title}" to $label')),
    );
    return true;
  } catch (_) {
    return false;
  }
}

/// Saves a movie and marks it watched now, with an Undo.
Future<void> watchDraftNow(
  WidgetRef ref,
  MediaItem item,
  ScaffoldMessengerState messenger,
) async {
  // Read before waiting: the widget may be gone once the movie is saved.
  final db = ref.read(databaseProvider);
  try {
    await ref.read(repositoryProvider).add(resultFromDraft(item), Status.want);
    final id = await db.findId(item.type, item.externalId);
    final saved = id == null ? null : await db.watchItem(id).first;
    if (saved == null) throw StateError('The movie was not saved');
    await db.markDone(saved, counted: true);

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Marked "${item.title}" as watched'),
          // A snackbar with an action stays until dismissed unless
          // persist is false. Now it goes away by itself after 5 seconds.
          persist: false,
          duration: const Duration(seconds: 5),
          action: SnackBarAction(
            label: 'Undo',
            // Removes the movie again, together with its history.
            onPressed: () => db.deleteItem(saved.id),
          ),
        ),
      );
  } catch (_) {
    showAddFailed(messenger);
  }
}

void showAddFailed(ScaffoldMessengerState messenger) {
  messenger.showSnackBar(
    const SnackBar(
      content: Text('Could not add it. Check your connection and try again.'),
    ),
  );
}
