import 'package:drift/drift.dart';

import 'episodes.dart';
import 'media_items.dart';

class WatchLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId =>
      integer().references(MediaItems, #id, onDelete: KeyAction.cascade)();
  IntColumn get episodeId => integer().nullable().references(
    Episodes,
    #id,
    onDelete: KeyAction.cascade,
  )();
  DateTimeColumn get watchedAt => dateTime()();
  BoolColumn get counted => boolean().withDefault(const Constant(true))();
  IntColumn get minutes => integer().nullable()();
}
