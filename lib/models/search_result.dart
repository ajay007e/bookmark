import 'enums.dart';

/// One search hit from TMDB (movie, series) or Open Library (book).
class SearchResult {
  const SearchResult({
    required this.type,
    required this.externalId,
    required this.title,
    this.year,
    this.posterUrl,
    this.overview,
    this.author,
    this.pageCount,
    this.genres = '',
  });

  final MediaType type;
  final String externalId;
  final String title;
  final int? year;
  final String? posterUrl;
  final String? overview;
  final String? author;
  final int? pageCount;
  final String genres;

  String get subtitle => [if (year != null) '$year', ?author].join(' · ');
}
