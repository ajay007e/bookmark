import '../search_result.dart';
import 'cast_member.dart';
import 'watch_options.dart';

/// Extra movie details that are fetched when the detail page opens.
class MovieInfo {
  const MovieInfo({
    this.tagline,
    this.runtime,
    this.voteAverage,
    this.voteCount = 0,
    this.certification,
    this.directors = const [],
    this.writers = const [],
    this.cast = const [],
    this.similar = const [],
    this.releaseDate,
    this.releaseCountry,
    this.language,
    this.status,
    this.watch,
  });

  final String? tagline;
  final int? runtime; // minutes
  final double? voteAverage; // out of 10
  final int voteCount;
  final String? certification; // for example PG-13 or M
  final List<String> directors;
  final List<String> writers;
  final List<CastMember> cast;
  final List<SearchResult> similar;
  final DateTime? releaseDate;
  final String? releaseCountry; // null when the date is the general one
  final String? language; // original language, for example "English"
  final String? status; // Released, Post Production, ...
  final WatchOptions? watch;
}
