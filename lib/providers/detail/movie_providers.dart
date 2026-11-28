import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/detail/movie_info.dart';
import '../core/api_providers.dart';
import '../settings/region_provider.dart';

/// Extra movie details (rating, cast, runtime) from TMDB, fetched when a
/// page opens. Uses the region from You > Streaming, and reloads when it
/// changes.
final movieInfoProvider = FutureProvider.family<MovieInfo, String>(
  (ref, tmdbId) async {
    final region = await ref.watch(regionProvider.future);
    return ref.watch(tmdbProvider).movieInfo(tmdbId, region: region);
  },
  // no automatic retries, so the offline note shows quickly
  retry: (count, error) => null,
);
