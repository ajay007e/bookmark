import 'package:flutter/material.dart';

import '../../../../core/format.dart';
import '../../../../data/database/app_database.dart';
import '../../../../models/detail/season_detail.dart';
import '../score_line.dart';

/// n. title / rating · date · runtime / description
class EpisodeSummary extends StatelessWidget {
  const EpisodeSummary({
    super.key,
    required this.episode,
    this.detail,
    required this.aired,
    required this.expanded,
  });

  final Episode episode;
  final EpisodeDetail? detail;
  final bool aired;

  /// Shows the whole description instead of three lines.
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final e = episode;
    final d = detail;

    final air = e.airDate ?? d?.airDate;
    final minutes = d?.runtime ?? e.runtime;
    final title = d?.title ?? e.title ?? 'Episode ${e.episodeNumber}';
    final overview = d?.overview ?? '';

    final dateText = air == null
        ? 'Air date not announced'
        : (aired ? formatDate(air) : 'Airs ${formatDate(air)}');
    final meta = [
      dateText,
      if (minutes != null) formatMinutes(minutes),
    ].join(' · ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${e.episodeNumber}. $title',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: text.titleSmall,
        ),
        const SizedBox(height: 4),
        ScoreLine(score: d?.voteAverage, details: meta),
        if (overview.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              overview,
              maxLines: expanded ? null : 3,
              overflow: expanded ? TextOverflow.visible : TextOverflow.ellipsis,
              style: text.bodySmall,
            ),
          ),
      ],
    );
  }
}
