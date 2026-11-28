import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/detail/book_info.dart';
import '../models/detail/movie_info.dart';
import '../models/detail/season_detail.dart';
import '../models/detail/series_info.dart';
import '../data/api/open_library/open_library_client.dart';
import '../models/search_result.dart';
import '../data/api/tmdb/tmdb_client.dart';
import '../data/database/app_database.dart';
import '../data/repositories/library_repository.dart';
import 'settings/region_provider.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final tmdbProvider = Provider<TmdbClient>((ref) => TmdbClient());

final openLibraryProvider =
Provider<OpenLibraryClient>((ref) => OpenLibraryClient());

final repositoryProvider = Provider<LibraryRepository>(
      (ref) => LibraryRepository(ref.watch(databaseProvider), ref.watch(tmdbProvider)),
);

final itemCountProvider = StreamProvider<int>(
      (ref) => ref.watch(databaseProvider).itemCount(),
);

final heroProvider = StreamProvider<List<MediaItem>>(
      (ref) => ref.watch(databaseProvider).hero(),
);

final recentWatchedProvider = StreamProvider<List<MediaItem>>(
      (ref) => ref.watch(databaseProvider).recentWatched(),
);

final recentReadProvider = StreamProvider<List<MediaItem>>(
      (ref) => ref.watch(databaseProvider).recentRead(),
);

final wishlistProvider = StreamProvider.family<List<MediaItem>, MediaType>(
      (ref, type) => ref.watch(databaseProvider).wishlist(type),
);

final itemsByTypeProvider = StreamProvider.family<List<MediaItem>, MediaType>(
      (ref, type) => ref.watch(databaseProvider).byType(type),
);

/// One item by its database id. Updates live when the item changes.
final itemProvider = StreamProvider.family<MediaItem?, int>(
      (ref, id) => ref.watch(databaseProvider).watchItem(id),
);

/// Extra movie details (rating, cast, runtime) from TMDB, fetched when a page opens.
/// Uses the region from You > Streaming, and reloads when it changes.
final movieInfoProvider = FutureProvider.family<MovieInfo, String>(
      (ref, tmdbId) async {
    final region = await ref.watch(regionProvider.future);
    return ref.watch(tmdbProvider).movieInfo(tmdbId, region: region);
  },
  retry: (count, error) => null, // no automatic retries, so the offline note shows quickly
);

/// Extra book details (description, rating, subjects) from Open Library.
final bookInfoProvider = FutureProvider.family<BookInfo, String>(
      (ref, workKey) => ref.watch(openLibraryProvider).bookInfo(workKey),
  retry: (count, error) => null,
);

/// Extra series details (rating, cast, recommendations) from TMDB.
final seriesInfoProvider = FutureProvider.family<SeriesInfo, String>(
      (ref, tmdbId) async {
    final region = await ref.watch(regionProvider.future);
    return ref.watch(tmdbProvider).seriesInfo(tmdbId, region: region);
  },
  retry: (count, error) => null,
);

/// All episodes of one series (by database id). Updates live when ticked.
final episodesProvider = StreamProvider.family<List<Episode>, int>(
      (ref, seriesId) => ref.watch(databaseProvider).watchEpisodes(seriesId),
);

typedef BookKey = ({String key, String title, String? author});

/// "You may also like" for a book. Waits for the book's subjects first.
final bookSimilarProvider = FutureProvider.family<List<SearchResult>, BookKey>(
      (ref, book) async {
    final info = await ref.watch(bookInfoProvider(book.key).future);
    return ref.watch(openLibraryProvider).similarBooks(
      workKey: book.key,
      title: book.title,
      author: book.author,
      subjects: info.subjects,
    );
  },
  retry: (count, error) => null,
);

typedef SeasonKey = ({String tmdbId, int season});

/// One season's posters, episode images, ratings and descriptions from TMDB.
final seasonDetailProvider = FutureProvider.family<SeasonDetail, SeasonKey>(
      (ref, k) => ref.watch(tmdbProvider).seasonDetail(k.tmdbId, k.season),
  retry: (count, error) => null,
);

/// Genres in the library with counts, for the Lists segment.
final genreCountsProvider = StreamProvider<List<({String name, int count})>>(
      (ref) => ref.watch(databaseProvider).genreCounts(),
);

/// Everything in the library with one genre.
final itemsByGenreProvider = StreamProvider.family<List<MediaItem>, String>(
      (ref, genre) => ref.watch(databaseProvider).byGenre(genre),
);

/// Every custom list with its item count.
final listsProvider = StreamProvider<List<({UserList list, int count})>>(
      (ref) => ref.watch(databaseProvider).listsWithCounts(),
);

final listProvider = StreamProvider.family<UserList?, int>(
      (ref, id) => ref.watch(databaseProvider).watchList(id),
);

final listItemsProvider = StreamProvider.family<List<MediaItem>, int>(
      (ref, id) => ref.watch(databaseProvider).itemsInList(id),
);

/// The ids of the lists one item is in.
final itemListIdsProvider = StreamProvider.family<Set<int>, int>(
      (ref, itemId) => ref.watch(databaseProvider).listIdsOfItem(itemId),
);