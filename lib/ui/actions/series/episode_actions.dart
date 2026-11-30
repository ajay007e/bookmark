import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../providers/core/database_provider.dart';
import '../../widgets/series/now_or_earlier_sheet.dart';
import 'series_actions.dart';

/// A tap on an episode tick: marks it watched now, or unticks it.
void toggleEpisode(
  BuildContext context,
  WidgetRef ref, {
  required MediaItem series,
  required List<Episode> all,
  required Episode episode,
  required bool watched,
}) {
  if (watched) {
    markEpisodes(context, ref, series: series, all: all, targets: [episode]);
  } else {
    ref.read(databaseProvider).setEpisodesWatched(series.id, [
      episode.id,
    ], false);
  }
}

/// Long press on an episode tick: "watched now" or "watched earlier".
Future<void> markEpisodeNowOrEarlier(
  BuildContext context,
  WidgetRef ref, {
  required MediaItem series,
  required List<Episode> all,
  required Episode episode,
}) async {
  final counted = await askNowOrEarlier(
    context,
    title: 'Mark episode ${episode.episodeNumber} as watched',
  );
  if (counted == null || !context.mounted) return;
  await markEpisodes(
    context,
    ref,
    series: series,
    all: all,
    targets: [episode],
    counted: counted,
  );
}
