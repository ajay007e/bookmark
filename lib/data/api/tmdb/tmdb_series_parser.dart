import '../../../models/detail/series_info.dart';
import '../../../models/enums.dart';
import 'tmdb_json.dart';
import 'tmdb_people_parser.dart';
import 'tmdb_release_parser.dart';
import 'tmdb_result_parser.dart';
import 'tmdb_season_parser.dart';
import 'tmdb_watch_parser.dart';

/// Typical episode length of a series, or null.
int? tmdbSeriesRuntime(Map<String, dynamic> data) {
  final runs = (data['episode_run_time'] as List?) ?? const [];
  final value = runs.isNotEmpty
      ? runs.first
      : (data['last_episode_to_air'] as Map?)?['runtime'];
  return tmdbMinutes(value);
}

/// The series page details, from a series answer with its appended blocks.
SeriesInfo tmdbSeriesInfo(Map<String, dynamic> data, String region) {
  final credits = (data['credits'] as Map?) ?? const {};

  return SeriesInfo(
    tagline: tmdbText(data['tagline']),
    runtime: tmdbSeriesRuntime(data),
    voteAverage: (data['vote_average'] as num?)?.toDouble(),
    voteCount: (data['vote_count'] as num?)?.toInt() ?? 0,
    certification: tmdbTvRating(data['content_ratings'], region),
    status: data['status'] as String?,
    language: tmdbLanguage(data),
    creators: tmdbCreators(data),
    cast: tmdbCast(credits),
    similar: tmdbSimilar(data['recommendations'], MediaType.series),
    watch: tmdbWatchOptions(data['watch/providers'], region),
    seasons: tmdbSeasons(data['seasons']),
  );
}
