import '../../../models/enums.dart';
import '../../../models/search_result.dart';
import 'tmdb_images.dart';
import 'tmdb_json.dart';

/// One movie or series entry (search result or recommendation).
SearchResult tmdbSearchResult(Map<String, dynamic> m, MediaType type) {
  final isMovie = type == MediaType.movie;
  final date = (isMovie ? m['release_date'] : m['first_air_date']) as String?;
  return SearchResult(
    type: type,
    externalId: '${m['id']}',
    title: ((isMovie ? m['title'] : m['name']) as String?) ?? 'Untitled',
    year: tmdbYear(date),
    posterUrl: tmdbPoster(m['poster_path'] as String?),
    overview: m['overview'] as String?,
  );
}

/// TMDB's "recommendations" block, keeping only entries that have a poster.
List<SearchResult> tmdbSimilar(dynamic recommendations, MediaType type) {
  return tmdbList((recommendations as Map?)?['results'])
      .where((m) => m['poster_path'] != null)
      .take(12)
      .map((m) => tmdbSearchResult(m, type))
      .toList();
}
