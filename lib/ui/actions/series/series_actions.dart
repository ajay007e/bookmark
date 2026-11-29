import 'dart:math' show min;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../data/database/episode_status.dart';
import '../../../providers/core/database_provider.dart';
import '../../../providers/core/repository_provider.dart';
import '../../../providers/draft/draft_item.dart';
import '../../../providers/draft/draft_saving.dart';
import '../../widgets/series/earlier_episodes_dialog.dart';
import '../tracking/draft_actions.dart';

/// Marks [targets] as watched. [counted] true = watched now, false = earlier.
/// If earlier aired episodes (this season or earlier seasons) are still
/// unticked, asks whether to tick them too. Those earlier ones are always
/// saved as "watched earlier", so they stay out of your watch time.
Future<void> tickEpisodes(
  BuildContext context,
  WidgetRef ref, {
  required int seriesId,
  required List<Episode> all,
  required List<Episode> targets,
  bool counted = true,
}) async {
  if (targets.isEmpty) return;
  final db = ref.read(databaseProvider);
  final now = DateTime.now();

  final targetIds = targets.map((e) => e.id).toSet();
  final first = targets.map((e) => e.seriesOrder).reduce(min);
  final earlier = all
      .where(
        (e) =>
            !e.watched &&
            e.hasAiredBy(now) &&
            !targetIds.contains(e.id) &&
            e.seriesOrder < first,
      )
      .toList();

  var earlierIds = <int>[];
  if (earlier.isNotEmpty) {
    final answer = await askMarkEarlier(
      context,
      earlierCount: earlier.length,
      targetCount: targets.length,
    );
    if (answer == null) return; // Cancel or tapped outside: change nothing
    if (answer) earlierIds = earlier.map((e) => e.id).toList();
  }

  if (earlierIds.isNotEmpty) {
    await db.setEpisodesWatched(seriesId, earlierIds, true, counted: false);
  }
  await db.setEpisodesWatched(seriesId, targetIds, true, counted: counted);
}

/// Like [tickEpisodes], but also works for a series that is not saved yet:
/// it saves the series (as Want, with all its episodes) and then marks the
/// same episodes in the saved copy. While that happens the series page shows
/// a full-page spinner (see draftSavingProvider).
Future<void> markEpisodes(
  BuildContext context,
  WidgetRef ref, {
  required MediaItem series,
  required List<Episode> all,
  required List<Episode> targets,
  bool counted = true,
}) async {
  if (!series.isDraft) {
    return tickEpisodes(
      context,
      ref,
      seriesId: series.id,
      all: all,
      targets: targets,
      counted: counted,
    );
  }

  // Grab everything we need before the first await.
  final db = ref.read(databaseProvider);
  final repo = ref.read(repositoryProvider);
  final saving = ref.read(draftSavingProvider.notifier);
  final messenger = ScaffoldMessenger.of(context);

  saving.set(true);
  try {
    try {
      await repo.add(resultFromDraft(series), Status.want);
    } catch (_) {
      showAddFailed(messenger);
      return;
    }

    final id = await db.findId(series.type, series.externalId);
    if (id == null || !context.mounted) return;

    // Match the unsaved episodes with the saved ones by season and number.
    final saved = await db.episodesOf(id);
    final wanted = {for (final e in targets) (e.seasonNumber, e.episodeNumber)};
    final savedTargets = [
      for (final e in saved)
        if (wanted.contains((e.seasonNumber, e.episodeNumber))) e,
    ];

    if (!context.mounted) return;
    await tickEpisodes(
      context,
      ref,
      seriesId: id,
      all: saved,
      targets: savedTargets,
      counted: counted,
    );
  } finally {
    saving.set(false);
  }
}
