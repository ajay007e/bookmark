import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../models/detail/season_detail.dart';
import '../../models/detail/series_info.dart';
import '../core/api_providers.dart';
import '../core/database_provider.dart';
import '../settings/region_provider.dart';

/// Extra series details (rating, cast, recommendations) from TMDB.
final seriesInfoProvider = FutureProvider.family<SeriesInfo, String>(
  (ref, tmdbId) async {
    final region = await ref.watch(regionProvider.future);
    return ref.watch(tmdbProvider).seriesInfo(tmdbId, region: region);
  },
  retry: (count, error) => null,
);

/// All episodes of one series (by database id). Updates live when ticked.
final episodesProvider = StreamProvider.family<List<Episode>, int>(
  (ref, seriesId) => ref.watch(databaseProvider).watchEpisodes(seriesId),
);

typedef SeasonKey = ({String tmdbId, int season});

/// One season's posters, episode images, ratings and descriptions from TMDB.
final seasonDetailProvider = FutureProvider.family<SeasonDetail, SeasonKey>(
  (ref, k) => ref.watch(tmdbProvider).seasonDetail(k.tmdbId, k.season),
  retry: (count, error) => null,
);
