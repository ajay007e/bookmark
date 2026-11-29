import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/count_labels.dart';
import '../../../data/database/app_database.dart';
import '../../../providers/core/database_provider.dart';
import '../../widgets/common/dialogs/confirm_dialog.dart';
import '../../widgets/series/now_or_earlier_sheet.dart';
import 'series_actions.dart';

/// Asks "now or earlier", then marks the episodes in [targets] as watched.
Future<void> markSeasonNowOrEarlier(
  BuildContext context,
  WidgetRef ref, {
  required MediaItem series,
  required List<Episode> all,
  required List<Episode> targets,
}) async {
  final counted = await askNowOrEarlier(
    context,
    title: 'Mark ${episodeCountLabel(targets.length)} as watched',
  );
  if (counted == null || !context.mounted) return;
  await markEpisodes(
    context,
    ref,
    series: series,
    all: all,
    targets: targets,
    counted: counted,
  );
}

/// Asks first, then unticks the [watched] episodes of a season.
Future<void> unmarkSeason(
  BuildContext context,
  WidgetRef ref, {
  required MediaItem series,
  required List<Episode> watched,
}) async {
  final db = ref.read(databaseProvider);
  final ok = await confirmDialog(
    context,
    title: 'Mark season as unwatched?',
    message:
        'All ${watched.length} watched episodes in this season will be unticked.',
    yes: 'Unmark',
  );
  if (ok) {
    await db.setEpisodesWatched(series.id, watched.map((e) => e.id), false);
  }
}
