import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import '../../../../models/detail/season_info.dart';
import '../../common/poster/poster_image.dart';
import '../../common/poster/rounded_poster.dart';
import 'season_summary.dart';

/// A fixed-size card for the season strip on the Episodes tab:
/// the season poster next to its [SeasonSummary].
class SeasonCard extends StatelessWidget {
  const SeasonCard({
    super.key,
    required this.season,
    required this.episodes,
    this.info,
    required this.selected,
    required this.onTap,
  });

  static const width = 300.0;
  static const height = 140.0;

  final int season;
  final List<Episode> episodes; // this season's episodes from the database
  final SeasonInfo? info; // from TMDB, null while loading or offline
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: selected
          ? scheme.secondaryContainer
          : scheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: selected ? scheme.primary : Colors.transparent,
          width: 2,
        ),
      ),
      child: InkWell(
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        onTap: onTap,
        child: SizedBox(
          width: width,
          height: height,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                SizedBox(
                  height: height - 16,
                  child: RoundedPoster(
                    child: PosterImage(
                      type: MediaType.series,
                      title: 'Season $season',
                      url: info?.posterUrl,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SeasonSummary(
                    season: season,
                    episodes: episodes,
                    info: info,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
