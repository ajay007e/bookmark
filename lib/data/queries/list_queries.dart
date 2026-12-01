import 'package:drift/drift.dart';

import '../database/app_database.dart';

/// The user's own lists.
extension ListQueries on AppDatabase {
  Stream<List<({UserList list, int count})>> listsWithCounts() {
    final count = listEntries.itemId.count();
    final query =
        select(userLists).join([
            leftOuterJoin(
              listEntries,
              listEntries.listId.equalsExp(userLists.id),
            ),
          ])
          ..addColumns([count])
          ..groupBy([userLists.id]);

    return query.watch().map((rows) {
      final all = [
        for (final r in rows)
          (list: r.readTable(userLists), count: r.read(count) ?? 0),
      ];
      all.sort(
        (a, b) =>
            a.list.name.toLowerCase().compareTo(b.list.name.toLowerCase()),
      );
      return all;
    });
  }

  Stream<UserList?> watchList(int id) =>
      (select(userLists)..where((l) => l.id.equals(id))).watchSingleOrNull();

  Stream<List<MediaItem>> itemsInList(int listId) {
    final query =
        select(mediaItems).join([
            innerJoin(listEntries, listEntries.itemId.equalsExp(mediaItems.id)),
          ])
          ..where(listEntries.listId.equals(listId))
          ..orderBy([OrderingTerm.asc(mediaItems.title)]);
    return query.watch().map(
      (rows) => [for (final r in rows) r.readTable(mediaItems)],
    );
  }

  Stream<Set<int>> listIdsOfItem(int itemId) =>
      (select(listEntries)..where((e) => e.itemId.equals(itemId))).watch().map(
        (rows) => {for (final r in rows) r.listId},
      );

  Future<int?> createList(String name) async {
    final clean = name.trim();
    if (clean.isEmpty) return null;
    final all = await select(userLists).get();
    if (all.any((l) => l.name.toLowerCase() == clean.toLowerCase())) {
      return null;
    }
    return into(userLists).insert(UserListsCompanion.insert(name: clean));
  }

  Future<bool> renameList(int id, String name) async {
    final clean = name.trim();
    if (clean.isEmpty) return false;
    final all = await select(userLists).get();
    if (all.any(
      (l) => l.id != id && l.name.toLowerCase() == clean.toLowerCase(),
    )) {
      return false;
    }
    await (update(userLists)..where((l) => l.id.equals(id))).write(
      UserListsCompanion(name: Value(clean)),
    );
    return true;
  }

  Future<void> deleteList(int id) =>
      (delete(userLists)..where((l) => l.id.equals(id))).go();

  Future<void> setInList(int listId, int itemId, bool inList) {
    if (inList) {
      return into(listEntries).insert(
        ListEntriesCompanion.insert(listId: listId, itemId: itemId),
        mode: InsertMode.insertOrIgnore,
      );
    }
    return (delete(
      listEntries,
    )..where((e) => e.listId.equals(listId) & e.itemId.equals(itemId))).go();
  }
}
