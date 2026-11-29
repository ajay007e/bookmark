import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/watch/watch_action.dart';
import '../../../providers/core/database_provider.dart';
import '../../widgets/tracking/menu/watch_menu_sheet.dart';
import '../reading/reading_actions.dart';
import 'run_watch_action.dart';
import 'watch_menu_entries.dart';

/// Opens the menu of an item and carries out the picked action.
Future<void> showWatchMenu(
  BuildContext context,
  WidgetRef ref,
  MediaItem item,
  List<Episode> episodes,
) async {
  final picked = await showWatchMenuSheet(
    context,
    item,
    menuFor(item, episodes),
  );

  if (picked != null && context.mounted) {
    await runWatchAction(context, ref, item, picked, episodes: episodes);
  }
}

/// A tap on the tick of a saved movie or book moves it along.
Future<void> tapTick(
  BuildContext context,
  WidgetRef ref,
  MediaItem item,
  List<Episode> episodes,
) async {
  if (item.type == MediaType.series) return;
  final db = ref.read(databaseProvider);
  final book = item.type == MediaType.book;

  switch (item.status) {
    case Status.want:
      if (book) {
        await startReading(context, ref, item);
      } else {
        await db.markDone(item, counted: true);
      }
    case Status.inProgress:
      await db.markBookRead(item.id, counted: true);
    case Status.dropped:
      await startReading(context, ref, item);
    case Status.done:
      await runWatchAction(context, ref, item, WatchAction.backToWant);
  }
}
