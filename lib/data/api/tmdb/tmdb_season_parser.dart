import '../../../models/detail/season_detail.dart';
import '../../../models/detail/season_info.dart';
import '../../../models/series_details.dart';
import 'tmdb_images.dart';
import 'tmdb_json.dart';

/// The seasons listed on a series (specials are skipped).
List<SeasonInfo> tmdbSeasons(dynamic seasons) =>
    tmdbList(seasons)
        .where((s) => ((s['season_number'] as num?)?.toInt() ?? 0) > 0)
        .map(
          (s) => SeasonInfo(
            number: (s['season_number'] as num).toInt(),
            overview: tmdbText(s['overview']),
            posterUrl: tmdbPoster(s['poster_path'] as String?),
            voteAverage: tmdbRating(s['vote_average']),
            airDate: tmdbDate(s['air_date']),
            episodeCount: (s['episode_count'] as num?)?.toInt() ?? 0,
          ),
        )
        .toList();

/// The details of one season, with its episodes by number.
SeasonDetail tmdbSeasonDetail(Map<String, dynamic> data) {
  final episodes = <int, EpisodeDetail>{};
  for (final e in tmdbList(data['episodes'])) {
    final number = (e['episode_number'] as num).toInt();
    episodes[number] = EpisodeDetail(
      title: e['name'] as String?,
      overview: tmdbText(e['overview']),
      stillUrl: tmdbStill(e['still_path'] as String?),
      voteAverage: tmdbRating(e['vote_average']),
      runtime: tmdbMinutes(e['runtime']),
      airDate: tmdbDate(e['air_date']),
    );
  }

  return SeasonDetail(
    posterUrl: tmdbPoster(data['poster_path'] as String?),
    airDate: tmdbDate(data['air_date']),
    episodes: episodes,
  );
}

/// The episodes of one season, as saved on the phone.
List<EpisodeInfo> tmdbEpisodes(int season, Map<String, dynamic> data) => [
  for (final e in tmdbList(data['episodes']))
    EpisodeInfo(
      season: season,
      number: e['episode_number'] as int,
      title: e['name'] as String?,
      airDate: tmdbDate(e['air_date']),
      runtime: tmdbMinutes(e['runtime']),
    ),
];
