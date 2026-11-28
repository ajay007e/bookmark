import '../../../models/enums.dart';
import '../../../models/search_result.dart';

/// The fields a book search asks for.
const openLibrarySearchFields =
    'key,title,author_name,first_publish_year,cover_i,'
    'number_of_pages_median,subject';

/// One book from a search answer.
SearchResult openLibraryResult(Map<String, dynamic> d) {
  final authors = (d['author_name'] as List?)?.cast<String>() ?? const [];
  final subjects = (d['subject'] as List?)?.cast<String>() ?? const [];
  final cover = d['cover_i'];
  return SearchResult(
    type: MediaType.book,
    externalId: d['key'] as String,
    title: (d['title'] as String?) ?? 'Untitled',
    year: d['first_publish_year'] as int?,
    posterUrl: cover == null
        ? null
        : 'https://covers.openlibrary.org/b/id/$cover-M.jpg',
    author: authors.isEmpty ? null : authors.first,
    pageCount: d['number_of_pages_median'] as int?,
    genres: subjects.take(3).map((s) => s.replaceAll(',', ' ')).join(','),
  );
}
