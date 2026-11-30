import 'package:drift/drift.dart';

import '../database/app_database.dart';

/// Reading and changing single movies, series and books.
extension ItemQueries on AppDatabase {
  Future<int> addItem(MediaItemsCompanion item) =>
      into(mediaItems).insert(item, mode: InsertMode.insertOrIgnore);

  Stream<MediaItem?> watchItem(int id) =>
      (select(mediaItems)..where((t) => t.id.equals(id))).watchSingleOrNull();

  Future<int?> findId(MediaType type, String externalId) async {
    final row =
        await (select(mediaItems)..where(
              (t) => t.type.equalsValue(type) & t.externalId.equals(externalId),
            ))
            .getSingleOrNull();
    return row?.id;
  }

  Future<void> setStatus(int id, Status status, {bool touch = true}) =>
      (update(mediaItems)..where((t) => t.id.equals(id))).write(
        MediaItemsCompanion(
          status: Value(status),
          dropReason: status == Status.dropped
              ? const Value.absent()
              : const Value(null),
          droppedAtPage: status == Status.dropped
              ? const Value.absent()
              : const Value(null),
          lastActivityAt: touch ? Value(DateTime.now()) : const Value.absent(),
        ),
      );

  Future<void> setDropped(int id, String? reason, int? page) =>
      (update(mediaItems)..where((t) => t.id.equals(id))).write(
        MediaItemsCompanion(
          status: const Value(Status.dropped),
          dropReason: Value(reason),
          droppedAtPage: Value(page),
          lastActivityAt: Value(DateTime.now()),
        ),
      );

  Future<void> setPage(int id, int page) =>
      (update(mediaItems)..where((t) => t.id.equals(id))).write(
        MediaItemsCompanion(
          currentPage: Value(page),
          lastActivityAt: Value(DateTime.now()),
        ),
      );

  Future<void> setRating(int id, int? rating) =>
      (update(mediaItems)..where((t) => t.id.equals(id))).write(
        MediaItemsCompanion(
          rating: Value(rating),
          lastActivityAt: Value(DateTime.now()),
        ),
      );

  Future<void> deleteItem(int id) =>
      (delete(mediaItems)..where((t) => t.id.equals(id))).go();

  Stream<int> itemCount() {
    final count = mediaItems.id.count();
    return (selectOnly(
      mediaItems,
    )..addColumns([count])).map((row) => row.read(count) ?? 0).watchSingle();
  }
}
