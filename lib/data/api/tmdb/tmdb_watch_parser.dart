import '../../../models/detail/watch_options.dart';
import 'tmdb_images.dart';
import 'tmdb_json.dart';

/// Streaming, free, rental and purchase options in [region].
WatchOptions tmdbWatchOptions(dynamic block, String region) {
  final found = ((block as Map?)?['results'] as Map?)?[region] as Map?;
  if (found == null) return const WatchOptions();

  List<WatchProvider> list(String key) => tmdbList(found[key])
      .map(
        (p) => WatchProvider(
          name: (p['provider_name'] as String?) ?? '',
          logoUrl: tmdbLogo(p['logo_path'] as String?),
        ),
      )
      .toList();

  return WatchOptions(
    link: found['link'] as String?,
    stream: list('flatrate'),
    free: [...list('free'), ...list('ads')],
    rent: list('rent'),
    buy: list('buy'),
  );
}
