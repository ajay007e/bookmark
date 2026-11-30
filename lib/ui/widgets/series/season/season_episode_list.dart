import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import '../../../../models/detail/season_detail.dart';
import '../episode/episode_card.dart';
import 'season_button.dart';
import 'season_progress_header.dart';

/// The scrolling part of the Episodes tab: progress, the season button and one
/// card per episode of the shown season.
class SeasonEpisodeList extends StatelessWidget {
  const SeasonEpisodeList({
    super.key,
    required this.controller,
    required this.series,
    required this.all,
    required this.season,
    this.detail,
    this.targetId,
    required this.targetKey,
    required this.onToggle,
    required this.onLongPress,
  });

  final ScrollController controller;
  final MediaItem series;
  final List<Episode> all; // every episode of the series
  final List<Episode> season; // only the shown season's episodes
  final SeasonDetail? detail; // from TMDB, null while loading or offline

  /// The episode that gets [targetKey], so the page can scroll to it.
  final int? targetId;
  final GlobalKey targetKey;

  final void Function(Episode episode, bool watched) onToggle;
  final ValueChanged<Episode> onLongPress;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: controller,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SeasonProgressHeader(
            total: season.length,
            watched: season.where((e) => e.watched).length,
          ),
          if (season.isNotEmpty) ...[
            const SizedBox(height: 12),
            SeasonButton(series: series, all: all, season: season),
            const SizedBox(height: 4),
          ],
          for (final e in season) ...[
            EpisodeCard(
              key: e.id == targetId ? targetKey : ValueKey(e.id),
              episode: e,
              detail: detail?.episodes[e.episodeNumber],
              onToggle: (watched) => onToggle(e, watched),
              onLongPress: () => onLongPress(e),
            ),
            const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}
