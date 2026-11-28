import 'package:dio/dio.dart';

import '../../../config/regions.dart';
import '../../../config/secrets.dart';
import '../../../models/detail/movie_info.dart';
import '../../../models/detail/season_detail.dart';
import '../../../models/detail/series_info.dart';
import '../../../models/enums.dart';
import '../../../models/search_result.dart';
import '../../../models/series_details.dart';
import 'tmdb_images.dart';
import 'tmdb_json.dart';
import 'tmdb_movie_parser.dart';
import 'tmdb_result_parser.dart';
import 'tmdb_season_parser.dart';
import 'tmdb_series_parser.dart';

/// Requests to TMDB (movies and series). The parser files read the answers.
class TmdbClient {
  TmdbClient([Dio? dio])
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://api.themoviedb.org/3',
              queryParameters: {'api_key': tmdbApiKey},
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 20),
            ),
          );

  final Dio _dio;

  Future<Map<String, dynamic>> _get(String path, {String? append}) async {
    final res = await _dio.get(
      path,
      queryParameters: {'append_to_response': ?append},
    );
    return res.data as Map<String, dynamic>;
  }

  /// Search movies or series by title.
  Future<List<SearchResult>> search(MediaType type, String query) async {
    final isMovie = type == MediaType.movie;
    final res = await _dio.get(
      isMovie ? '/search/movie' : '/search/tv',
      queryParameters: {'query': query, 'include_adult': false},
    );
    final results = (res.data['results'] as List).cast<Map<String, dynamic>>();
    return results.map((m) => tmdbSearchResult(m, type)).toList();
  }

  /// Genres and runtime, saved when a movie is added.
  Future<({String genres, int? runtime})> movieBasics(String id) async {
    final data = await _get('/movie/$id');
    return (
      genres: tmdbGenreNames(data['genres']),
      runtime: tmdbMinutes(data['runtime']),
    );
  }

  /// Everything the movie page shows beyond what is saved on the phone.
  /// [region] decides the streaming options, age rating and release date.
  Future<MovieInfo> movieInfo(String id, {String region = defaultRegion}) async {
    final data = await _get(
      '/movie/$id',
      append: 'credits,release_dates,recommendations,watch/providers',
    );
    return tmdbMovieInfo(data, region);
  }

  /// Everything the series page shows beyond what is saved on the phone.
  Future<SeriesInfo> seriesInfo(
    String id, {
    String region = defaultRegion,
  }) async {
    final data = await _get(
      '/tv/$id',
      append: 'credits,content_ratings,recommendations,watch/providers',
    );
    return tmdbSeriesInfo(data, region);
  }

  /// Poster, and every episode's image, rating, runtime and description.
  Future<SeasonDetail> seasonDetail(String tvId, int season) async {
    return tmdbSeasonDetail(await _get('/tv/$tvId/season/$season'));
  }

  /// Genres, runtime, show status and every episode of every season
  /// (specials are skipped).
  Future<SeriesDetails> seriesDetails(String id) async {
    final data = await _get('/tv/$id');
    final genres = tmdbGenreNames(data['genres']);

    final seasonNumbers = (data['seasons'] as List)
        .map((s) => (s as Map)['season_number'] as int)
        .where((n) => n > 0)
        .toList();

    final seasons = await Future.wait(
      seasonNumbers.map(
        (n) async => MapEntry(n, await _get('/tv/$id/season/$n')),
      ),
    );

    return SeriesDetails(
      genres: genres,
      episodes: [
        for (final s in seasons) ...tmdbEpisodes(s.key, s.value),
      ],
      runtime: tmdbSeriesRuntime(data),
      ongoing: showIsOngoing(data['status'] as String?),
    );
  }

  /// Wide backdrop image of a series (used in notifications). Null if none.
  Future<String?> seriesBackdrop(String id) async {
    final data = await _get('/tv/$id');
    return tmdbBackdrop(data['backdrop_path'] as String?);
  }
}
