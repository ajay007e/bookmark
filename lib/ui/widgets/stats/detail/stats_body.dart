import 'package:flutter/material.dart';

import '../../../../models/stats/stats_filter.dart';
import '../../../../models/stats/stats_period.dart';
import '../../../../models/stats/stats_summary.dart';
import '../../../../services/stats/stat_tiles.dart';
import 'activity_card.dart';
import 'stat_tile_grid.dart';
import 'stats_headline.dart';
import 'stats_notes.dart';
import 'stats_section_card.dart';
import 'top_genres_card.dart';
import 'watch_split_bar.dart';

/// Everything on the Stats page below the filter and period choices.
class StatsBody extends StatelessWidget {
  const StatsBody({
    super.key,
    required this.summary,
    required this.filter,
    required this.period,
    required this.dropped,
  });

  final StatsSummary summary;
  final StatsFilter filter;
  final StatsPeriod period;
  final int dropped; // books marked "did not complete"

  @override
  Widget build(BuildContext context) {
    final s = summary;
    final splitTotal = s.movieMinutes + s.seriesMinutes;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StatsHeadline(summary: s, filter: filter, period: period),

          if (s.hasActivity) ...[
            const SizedBox(height: 12),
            StatTileGrid(tiles: statTiles(s, filter, dropped)),

            const SizedBox(height: 12),
            ActivityCard(summary: s, filter: filter, period: period),

            if (filter == StatsFilter.all && splitTotal > 0) ...[
              const SizedBox(height: 12),
              StatsSectionCard(
                title: 'Movies vs series',
                subtitle: 'Share of your watch time',
                child: WatchSplitBar(
                  movieMinutes: s.movieMinutes,
                  seriesMinutes: s.seriesMinutes,
                ),
              ),
            ],

            if (s.genres.isNotEmpty) ...[
              const SizedBox(height: 12),
              TopGenresCard(genres: s.genres),
            ],
          ],

          const SizedBox(height: 16),
          StatsNotes(isBooks: filter == StatsFilter.books),
        ],
      ),
    );
  }
}
