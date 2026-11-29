import 'package:flutter/material.dart';

import '../../../../core/count_labels.dart';
import '../../../../data/database/app_database.dart';
import '../../../../models/detail/season_info.dart';
import '../../common/rounded_progress_bar.dart';
import '../score_line.dart';
import '../../../../data/database/episode_status.dart';

/// Season n            5/10
/// rating · year · n episodes
/// overview or details
/// progress bar
class SeasonSummary extends StatelessWidget {
  const SeasonSummary({
    super.key,
    required this.season,
    required this.episodes,
    this.info,
  });

  final int season;
  final List<Episode> episodes; // this season's episodes from the database
  final SeasonInfo? info; // from TMDB, null while loading or offline

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final now = DateTime.now();

    final count = episodes.isNotEmpty
        ? episodes.length
        : (info?.episodeCount ?? 0);
    final watched = episodes.where((e) => e.watched).length;
    final aired = episodes.where((e) => e.hasAiredBy(now)).length;
    final year =
        info?.airDate?.year ??
        episodes.map((e) => e.airDate).whereType<DateTime>().firstOrNull?.year;
    final overview = info?.overview;

    final meta = [
      if (year != null) '$year',
      if (count > 0) episodeCountLabel(count),
    ].join(' · ');
    final detail = (overview != null && overview.isNotEmpty)
        ? overview
        : (episodes.isEmpty ? '' : 'Aired $aired of $count episodes.');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text('Season $season', style: text.titleMedium)),
            if (episodes.isNotEmpty)
              Text('$watched/$count', style: text.titleSmall),
          ],
        ),
        const SizedBox(height: 4),
        ScoreLine(score: info?.voteAverage, details: meta, singleLine: true),
        const SizedBox(height: 4),
        Expanded(
          child: detail.isEmpty
              ? const SizedBox.shrink()
              : Text(
                  detail,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySmall,
                ),
        ),
        if (episodes.isNotEmpty)
          RoundedProgressBar(
            height: 6,
            value: count == 0 ? 0 : watched / count,
          ),
      ],
    );
  }
}
