import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/api/open_library/open_library_client.dart';
import '../../data/api/tmdb/tmdb_client.dart';

final tmdbProvider = Provider<TmdbClient>((ref) => TmdbClient());

final openLibraryProvider = Provider<OpenLibraryClient>(
  (ref) => OpenLibraryClient(),
);
