import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../core/database_provider.dart';

// Live lists from the library. They update when the data changes.

final itemCountProvider = StreamProvider<int>(
  (ref) => ref.watch(databaseProvider).itemCount(),
);

final heroProvider = StreamProvider<List<MediaItem>>(
  (ref) => ref.watch(databaseProvider).hero(),
);

/// Wish list movies shown after the items in progress on the Home carousel.
final wantMoviesHeroProvider = StreamProvider<List<MediaItem>>(
  (ref) => ref.watch(databaseProvider).wantMoviesForHero(limit: 10),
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
