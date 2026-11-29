import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/app_database.dart';
import '../../../actions/series/season_actions.dart';
import '../../../actions/series/series_actions.dart';
import '../../../../data/database/episode_status.dart';

/// Tap = mark the season watched now. Long press = choose now or earlier.
class SeasonButton extends ConsumerWidget {
  const SeasonButton({
    super.key,
    required this.series,
    required this.all,
    required this.season,
  });

  final MediaItem series;
  final List<Episode> all; // every episode of the series
  final List<Episode> season; // only this season's episodes

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    final todo = season.where((e) => !e.watched && e.hasAiredBy(now)).toList();
    final watched = season.where((e) => e.watched).toList();

    if (todo.isEmpty && watched.isEmpty) return const SizedBox.shrink();

    if (todo.isNotEmpty) {
      return FilledButton.tonalIcon(
        onPressed: () => markEpisodes(
          context,
          ref,
          series: series,
          all: all,
          targets: todo,
        ),
        onLongPress: () => markSeasonNowOrEarlier(
          context,
          ref,
          series: series,
          all: all,
          targets: todo,
        ),
        icon: const Icon(Icons.done_all),
        label: const Text('Mark season as watched'),
      );
    }

    return OutlinedButton.icon(
      onPressed: () =>
          unmarkSeason(context, ref, series: series, watched: watched),
      icon: const Icon(Icons.undo),
      label: const Text('Mark season as unwatched'),
    );
  }
}
