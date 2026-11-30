import 'package:drift/drift.dart';

import '../database/app_database.dart';

/// Lists of titles by type and status.
extension LibraryQueries on AppDatabase {
  Stream<List<MediaItem>> recentWatched() =>
      (select(mediaItems)
            ..where(
              (t) =>
                  t.type.isInValues([MediaType.movie, MediaType.series]) &
                  t.status.isInValues([Status.inProgress, Status.done]),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.lastActivityAt)])
            ..limit(20))
          .watch();

  Stream<List<MediaItem>> recentRead() =>
      (select(mediaItems)
            ..where(
              (t) =>
                  t.type.equalsValue(MediaType.book) &
                  t.status.isInValues([Status.inProgress, Status.done]),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.lastActivityAt)])
            ..limit(20))
          .watch();

  Stream<List<MediaItem>> wishlist(MediaType type) =>
      (select(mediaItems)
            ..where(
              (t) =>
                  t.type.equalsValue(type) & t.status.equalsValue(Status.want),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.addedAt)]))
          .watch();

  Stream<List<MediaItem>> byType(MediaType type) =>
      (select(mediaItems)
            ..where((t) => t.type.equalsValue(type))
            ..orderBy([(t) => OrderingTerm.desc(t.lastActivityAt)]))
          .watch();
}
