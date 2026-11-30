import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../data/database/app_database.dart';
import '../../widgets/common/dialogs/confirm_dialog.dart';

// The menu actions that delete something, so each one asks first.

Future<void> confirmBackToWant(
  BuildContext context,
  AppDatabase db,
  MediaItem item,
) async {
  final book = item.type == MediaType.book;
  final ok = await confirmDialog(
    context,
    title: book ? 'Back to Want to read?' : 'Back to Want to watch?',
    message:
        'All history for "${item.title}" will be deleted, and it will no longer count in your stats.',
    yes: 'Delete history',
  );
  if (ok) await db.resetToWant(item.id);
}

Future<void> confirmUnwatchAll(
  BuildContext context,
  AppDatabase db,
  MediaItem item,
) async {
  final ok = await confirmDialog(
    context,
    title: 'Mark all episodes unwatched?',
    message:
        'All episodes will be unticked and removed from your watch history.',
    yes: 'Unmark',
  );
  if (ok) await db.clearSeriesProgress(item.id);
}

/// Deletes the item and leaves its page.
Future<void> confirmRemove(
  BuildContext context,
  AppDatabase db,
  GoRouter router,
  MediaItem item,
) async {
  final ok = await confirmDialog(
    context,
    title: 'Remove from Bookmark?',
    message: '"${item.title}" and its history will be deleted.',
    yes: 'Remove',
  );
  if (!ok) return;
  router.pop();
  await db.deleteItem(item.id);
}
