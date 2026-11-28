import 'package:drift/drift.dart';

import 'media_items.dart';

class ReadingLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId =>
      integer().references(MediaItems, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get readAt => dateTime()();
  IntColumn get fromPage => integer()();
  IntColumn get toPage => integer()();
  IntColumn get pages => integer().nullable()();
  IntColumn get minutes => integer().nullable()();

  // true while the book has no page count: fromPage and toPage are percent
  BoolColumn get inPercent => boolean().withDefault(const Constant(false))();
}
