import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/detail/book_info.dart';
import '../../models/search_result.dart';
import '../core/api_providers.dart';

/// Extra book details (description, rating, subjects) from Open Library.
final bookInfoProvider = FutureProvider.family<BookInfo, String>(
  (ref, workKey) => ref.watch(openLibraryProvider).bookInfo(workKey),
  retry: (count, error) => null,
);

typedef BookKey = ({String key, String title, String? author});

/// "You may also like" for a book. Waits for the book's subjects first.
final bookSimilarProvider = FutureProvider.family<List<SearchResult>, BookKey>(
  (ref, book) async {
    final info = await ref.watch(bookInfoProvider(book.key).future);
    return ref
        .watch(openLibraryProvider)
        .similarBooks(
          workKey: book.key,
          title: book.title,
          author: book.author,
          subjects: info.subjects,
        );
  },
  retry: (count, error) => null,
);
