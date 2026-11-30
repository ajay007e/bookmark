import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables.dart';

// Importing this file gives the database, its tables, rows and queries.
export '../queries/episode_queries.dart';
export '../queries/genre_queries.dart';
export '../queries/hero_queries.dart';
export '../queries/item_queries.dart';
export '../queries/library_queries.dart';
export '../queries/list_queries.dart';
export '../queries/mark_queries.dart';
export '../queries/reading_queries.dart';
export '../queries/series_queries.dart';
export '../queries/stats_queries.dart';
export 'book_progress.dart';
export 'tables.dart';

part 'app_database.g.dart';

/// The local SQLite database. Queries live in data/queries/.
@DriftDatabase(
  tables: [
    MediaItems,
    Episodes,
    UserLists,
    ListEntries,
    WatchLogs,
    ReadingLogs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'bookmark'));

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(mediaItems, mediaItems.runtime);
        await m.addColumn(mediaItems, mediaItems.ongoing);
        await m.addColumn(episodes, episodes.runtime);
        await m.createTable(watchLogs);
      }
      if (from < 3) {
        await m.addColumn(mediaItems, mediaItems.progressUnit);
        await m.createTable(readingLogs);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
