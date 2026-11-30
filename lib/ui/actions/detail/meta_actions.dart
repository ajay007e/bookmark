import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/detail/movie_info.dart';
import '../../../models/detail/season_detail.dart';
import '../../../models/detail/series_info.dart';
import '../../../providers/core/database_provider.dart';
import '../../../providers/draft/draft_item.dart';

// Details missing from older saved items are filled in when TMDB answers.

/// Older movies get their runtime saved the first time details load.
void saveMovieRuntime(
  WidgetRef ref,
  MediaItem movie,
  AsyncValue<MovieInfo> state,
) {
  final runtime = state.maybeWhen<int?>(
    data: (i) => i.runtime,
    orElse: () => null,
  );
  if (runtime != null && movie.runtime == null) {
    ref.read(databaseProvider).saveMeta(movie.id, runtime: runtime);
  }
}

/// Older series get their runtime and "still running" flag saved here.
void saveSeriesMeta(
  WidgetRef ref,
  MediaItem series,
  AsyncValue<SeriesInfo> state,
) {
  if (series.isDraft) return;
  final i = state.maybeWhen<SeriesInfo?>(data: (v) => v, orElse: () => null);
  if (i == null) return;
  final newRuntime = (series.runtime == null && i.runtime != null)
      ? i.runtime
      : null;
  final newOngoing = (i.ongoing != null && i.ongoing != series.ongoing)
      ? i.ongoing
      : null;
  if (newRuntime != null || newOngoing != null) {
    ref
        .read(databaseProvider)
        .saveMeta(series.id, runtime: newRuntime, ongoing: newOngoing);
  }
}

/// Older series saved no episode runtimes. Fills in those of one [season].
void saveEpisodeRuntimes(
  WidgetRef ref,
  MediaItem series,
  List<Episode> episodes,
  int season,
  AsyncValue<SeasonDetail> state,
) {
  if (series.isDraft) return;
  final d = state.maybeWhen<SeasonDetail?>(data: (v) => v, orElse: () => null);
  if (d == null) return;
  final missing = episodes.any(
    (e) => e.seasonNumber == season && e.runtime == null,
  );
  if (!missing) return;
  final runtimes = {
    for (final entry in d.episodes.entries)
      if (entry.value.runtime != null) entry.key: entry.value.runtime!,
  };
  ref.read(databaseProvider).fillEpisodeRuntimes(series.id, season, runtimes);
}
