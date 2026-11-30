import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import '../../../../models/detail/season_info.dart';
import 'season_card.dart';

/// The season cards in one sideways row.
class SeasonStrip extends StatelessWidget {
  const SeasonStrip({
    super.key,
    required this.controller,
    required this.seasons,
    required this.episodes,
    required this.infos,
    required this.selected,
    required this.onSelected,
  });

  final ScrollController controller;
  final List<int> seasons; // season numbers, in order
  final List<Episode> episodes; // every episode of the series
  final List<SeasonInfo> infos; // from TMDB, empty while loading or offline
  final int? selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SeasonCard.height + 16,
      child: ListView.separated(
        controller: controller,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: seasons.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (_, i) {
          final s = seasons[i];
          return SeasonCard(
            season: s,
            episodes: episodes.where((e) => e.seasonNumber == s).toList(),
            info: infos.where((x) => x.number == s).firstOrNull,
            selected: s == selected,
            onTap: () => onSelected(s),
          );
        },
      ),
    );
  }
}
