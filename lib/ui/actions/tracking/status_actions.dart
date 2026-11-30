import 'package:flutter/material.dart';

import '../../../data/database/app_database.dart';
import '../../../data/database/episode_status.dart';
import '../../../models/reading/progress_result.dart';
import '../../widgets/reading/drop/drop_sheet.dart';

// The menu actions that change the status of a saved item.

/// Moves an item to Watching or Reading. A book also saves its [progress].
Future<void> setInProgress(
  AppDatabase db,
  MediaItem item,
  ProgressResult? progress,
) async {
  if (progress != null) {
    await db.saveProgress(
      item.id,
      unit: progress.unit,
      pageCount: progress.pageCount,
      value: progress.value,
    );
  } else {
    await db.setStatus(item.id, Status.inProgress);
  }
}

/// Marks an item watched or read. For a series this ticks every aired episode.
/// [counted] true = now, false = earlier.
Future<void> markWatched(
  AppDatabase db,
  ScaffoldMessengerState messenger,
  MediaItem item,
  List<Episode> episodes, {
  required bool counted,
}) async {
  switch (item.type) {
    case MediaType.series:
      final now = DateTime.now();
      final todo = episodes
          .where((e) => !e.watched && e.hasAiredBy(now))
          .toList();
      if (todo.isEmpty) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              episodes.any((e) => e.watched)
                  ? "You're up to date."
                  : 'Nothing has aired yet.',
            ),
          ),
        );
        return;
      }
      await db.setEpisodesWatched(
        item.id,
        todo.map((e) => e.id),
        true,
        counted: counted,
      );

    case MediaType.book:
      await db.markBookRead(item.id, counted: counted);

    case MediaType.movie:
      await db.markDone(item, counted: counted);
  }
}

/// Asks why and where the user stopped, then marks the book not completed.
Future<void> markDidNotComplete(
  BuildContext context,
  AppDatabase db,
  MediaItem item,
) async {
  final result = await showDropSheet(
    context,
    reason: item.dropReason,
    page: item.droppedAtPage ?? item.pagesNow,
    pageCount: item.pageCount,
  );
  if (result != null) await db.setDropped(item.id, result.reason, result.page);
}
