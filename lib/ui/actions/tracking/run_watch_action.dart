import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../data/database/app_database.dart';
import '../../../models/labels.dart';
import '../../../models/reading/progress_result.dart';
import '../../../models/watch/watch_action.dart';
import '../../../providers/core/database_provider.dart';
import '../../../providers/draft/draft_item.dart';
import '../../../providers/draft/draft_saving.dart';
import '../../widgets/lists/add_to_list_sheet.dart';
import '../reading/reading_actions.dart';
import 'draft_actions.dart';
import 'history_actions.dart';
import 'status_actions.dart';

/// Carries out one menu action. An item that is not saved yet is saved first,
/// and a new series covers its page with a spinner meanwhile.
Future<void> runWatchAction(
  BuildContext context,
  WidgetRef ref,
  MediaItem original,
  WatchAction action, {
  List<Episode> episodes = const [],
}) async {
  final cover = original.isDraft && original.type == MediaType.series;
  final saving = ref.read(draftSavingProvider.notifier);
  if (cover) saving.set(true);
  try {
    await _saveAndRun(context, ref, original, action, episodes);
  } finally {
    if (cover) saving.set(false);
  }
}

Future<void> _saveAndRun(
  BuildContext context,
  WidgetRef ref,
  MediaItem original,
  WatchAction action,
  List<Episode> episodes,
) async {
  final db = ref.read(databaseProvider);
  final router = GoRouter.of(context);
  final messenger = ScaffoldMessenger.of(context);

  // Asked before saving, so cancelling leaves the library unchanged.
  ProgressResult? progress;
  if (action == WatchAction.watching && original.type == MediaType.book) {
    progress = await askProgress(context, ref, original, starting: true);
    if (progress == null || !context.mounted) return;
  }

  var item = original;
  var eps = episodes;
  if (original.isDraft) {
    try {
      final saved = await saveDraft(ref, original);
      if (saved == null) return;
      item = saved;
      if (item.type == MediaType.series) eps = await db.episodesOf(item.id);
    } catch (_) {
      showAddFailed(messenger);
      return;
    }
    if (!context.mounted) return;
  }

  switch (action) {
    case WatchAction.addToWant:
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            'Added "${item.title}" to ${statusLabel(item.type, Status.want)}',
          ),
        ),
      );

    case WatchAction.watching:
      await setInProgress(db, item, progress);

    case WatchAction.watchedNow:
    case WatchAction.watchedEarlier:
      await markWatched(
        db,
        messenger,
        item,
        eps,
        counted: action == WatchAction.watchedNow,
      );

    case WatchAction.backToWant:
      await confirmBackToWant(context, db, item);

    case WatchAction.unwatched:
      await confirmUnwatchAll(context, db, item);

    case WatchAction.updateProgress:
      await updateProgressFlow(context, ref, item);

    case WatchAction.didNotComplete:
      await markDidNotComplete(context, db, item);

    case WatchAction.addToList:
      ref.read(draftSavingProvider.notifier).set(false);
      await showAddToListSheet(context, item);

    case WatchAction.remove:
      await confirmRemove(context, db, router, item);
  }
}
