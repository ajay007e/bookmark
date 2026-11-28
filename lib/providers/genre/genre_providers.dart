import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../core/database_provider.dart';

/// Genres in the library with counts, for the Lists segment.
final genreCountsProvider = StreamProvider<List<({String name, int count})>>(
  (ref) => ref.watch(databaseProvider).genreCounts(),
);

/// Everything in the library with one genre.
final itemsByGenreProvider = StreamProvider.family<List<MediaItem>, String>(
  (ref, genre) => ref.watch(databaseProvider).byGenre(genre),
);
