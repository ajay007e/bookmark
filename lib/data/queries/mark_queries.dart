import 'package:drift/drift.dart';

import '../database/app_database.dart';

/// Marking titles as watched or read, and undoing it.
extension MarkQueries on AppDatabase {
  Future<void> addLog(
    int itemId, {
    int? episodeId,
    required bool counted,
    int? minutes,
  }) => into(watchLogs).insert(
    WatchLogsCompanion.insert(
      itemId: itemId,
      watchedAt: DateTime.now(),
      episodeId: Value(episodeId),
      counted: Value(counted),
      minutes: Value(minutes),
    ),
  );

  Future<void> markDone(MediaItem item, {required bool counted}) =>
      transaction(() async {
        await setStatus(item.id, Status.done, touch: counted);
        await addLog(
          item.id,
          counted: counted,
          minutes: item.type == MediaType.movie ? item.runtime : null,
        );
      });

  Future<void> markUnwatched(int itemId) => transaction(() async {
    final rows =
        await (select(watchLogs)
              ..where((l) => l.itemId.equals(itemId) & l.episodeId.isNull())
              ..orderBy([
                (l) => OrderingTerm.desc(l.watchedAt),
                (l) => OrderingTerm.desc(l.id),
              ]))
            .get();
    if (rows.isNotEmpty) {
      await (delete(watchLogs)..where((l) => l.id.equals(rows.first.id))).go();
    }
    if (rows.length <= 1) {
      await setStatus(itemId, Status.want, touch: false);
    }
  });

  Future<void> resetToWant(int itemId) => transaction(() async {
    await (delete(watchLogs)..where((l) => l.itemId.equals(itemId))).go();
    await (delete(readingLogs)..where((l) => l.itemId.equals(itemId))).go();
    await (update(mediaItems)..where((t) => t.id.equals(itemId))).write(
      const MediaItemsCompanion(currentPage: Value(0)),
    );
    await setStatus(itemId, Status.want, touch: false);
  });
}
