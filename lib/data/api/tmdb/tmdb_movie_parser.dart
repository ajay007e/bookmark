import '../../../models/detail/movie_info.dart';
import '../../../models/enums.dart';
import 'tmdb_json.dart';
import 'tmdb_people_parser.dart';
import 'tmdb_release_parser.dart';
import 'tmdb_result_parser.dart';
import 'tmdb_watch_parser.dart';

/// The movie page details, from a movie answer with its appended blocks.
MovieInfo tmdbMovieInfo(Map<String, dynamic> data, String region) {
  final credits = (data['credits'] as Map?) ?? const {};
  final release = tmdbRelease(data, region);

  return MovieInfo(
    tagline: tmdbText(data['tagline']),
    runtime: tmdbMinutes(data['runtime']),
    voteAverage: (data['vote_average'] as num?)?.toDouble(),
    voteCount: (data['vote_count'] as num?)?.toInt() ?? 0,
    certification: tmdbCertification(data['release_dates'], region),
    directors: tmdbDirectors(credits),
    writers: tmdbWriters(credits),
    cast: tmdbCast(credits),
    similar: tmdbSimilar(data['recommendations'], MediaType.movie),
    releaseDate: release.date,
    releaseCountry: release.country,
    language: tmdbLanguage(data),
    status: data['status'] as String?,
    watch: tmdbWatchOptions(data['watch/providers'], region),
  );
}
