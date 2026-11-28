import 'package:dio/dio.dart';

import '../../../models/detail/book_info.dart';
import '../../../models/search_result.dart';
import 'open_library_edition_parser.dart';
import 'open_library_search_parser.dart';
import 'open_library_similar.dart';
import 'open_library_work_parser.dart';

/// Requests to Open Library (books). The parser files read the answers.
class OpenLibraryClient {
  OpenLibraryClient([Dio? dio])
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://openlibrary.org',
              headers: {
                'User-Agent': 'Bookmark/1.0 (personal reading tracker)',
              },
              connectTimeout: const Duration(seconds: 15),
              receiveTimeout: const Duration(seconds: 20),
            ),
          );

  final Dio _dio;

  Future<List<SearchResult>> search(String query) =>
      _search({'q': query, 'limit': 25});

  Future<List<SearchResult>> _search(Map<String, dynamic> params) async {
    final res = await _dio.get(
      '/search.json',
      queryParameters: {...params, 'fields': openLibrarySearchFields},
    );
    final docs = (res.data['docs'] as List).cast<Map<String, dynamic>>();
    return docs.map(openLibraryResult).toList();
  }

  /// "You may also like": other books by the same author, then top-rated
  /// books in one of this book's subjects. Failures give an empty list.
  Future<List<SearchResult>> similarBooks({
    required String workKey,
    required String title,
    String? author,
    List<String> subjects = const [],
  }) async {
    Future<List<SearchResult>> safe(Map<String, dynamic> params) async {
      try {
        return await _search(params);
      } catch (_) {
        return const [];
      }
    }

    final topic = similarTopic(subjects);
    final cleanAuthor = author?.replaceAll('"', '').trim();
    final lists = await Future.wait([
      (cleanAuthor == null || cleanAuthor.isEmpty)
          ? Future.value(<SearchResult>[])
          : safe({'q': 'author:"$cleanAuthor"', 'sort': 'rating', 'limit': 12}),
      topic == null
          ? Future.value(<SearchResult>[])
          : safe({'q': 'subject:"$topic"', 'sort': 'rating', 'limit': 20}),
    ]);

    return pickSimilar(
      byAuthor: lists[0],
      byTopic: lists[1],
      workKey: workKey,
      title: title,
    );
  }

  /// The most prominent English edition. Best effort: any failure gives
  /// empty values.
  Future<BookEdition> _edition(String key) async {
    try {
      final res = await _dio.get(
        '$key/editions.json',
        queryParameters: {'limit': 30},
      );
      return openLibraryEdition(res.data);
    } catch (_) {
      return noEdition;
    }
  }

  /// Description, rating, subjects, language and publisher for the book page.
  /// [key] is the work key we store, for example "/works/OL45883W".
  Future<BookInfo> bookInfo(String key) async {
    final editionFuture = _edition(key); // runs alongside, never throws
    final work = (await _dio.get('$key.json')).data as Map<String, dynamic>;

    // The rating is a bonus, so a failure here must not break the page.
    var rating = noRating;
    try {
      final res = await _dio.get('$key/ratings.json');
      rating = openLibraryRating(res.data);
    } catch (_) {}

    final edition = await editionFuture;
    return BookInfo(
      description: openLibraryDescription(work['description']),
      ratingAverage: rating.average,
      ratingCount: rating.count,
      subjects: openLibrarySubjects(work),
      language: edition.language,
      publisher: edition.publisher,
      pages: edition.pages,
    );
  }
}
