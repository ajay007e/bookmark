import 'package:drift/drift.dart';

import 'media_items.dart';
import 'user_lists.dart';

class ListEntries extends Table {
  IntColumn get listId =>
      integer().references(UserLists, #id, onDelete: KeyAction.cascade)();
  IntColumn get itemId =>
      integer().references(MediaItems, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column> get primaryKey => {listId, itemId};
}
