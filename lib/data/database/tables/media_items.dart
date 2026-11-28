import 'package:drift/drift.dart';

import '../../../models/enums.dart';

class MediaItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get type => intEnum<MediaType>()();
  TextColumn get externalId => text()();
  TextColumn get title => text()();
  TextColumn get posterUrl => text().nullable()();
  TextColumn get overview => text().nullable()();
  IntColumn get year => integer().nullable()();
  TextColumn get genres => text().withDefault(const Constant(''))();
  IntColumn get status =>
      intEnum<Status>().withDefault(const Constant(0))();
  IntColumn get rating => integer().nullable()();
  IntColumn get runtime => integer().nullable()();
  BoolColumn get ongoing => boolean().nullable()();
  TextColumn get author => text().nullable()();
  IntColumn get pageCount => integer().nullable()();
  IntColumn get currentPage => integer().withDefault(const Constant(0))();
  IntColumn get progressUnit => intEnum<ProgressUnit>().nullable()();
  TextColumn get dropReason => text().nullable()();
  IntColumn get droppedAtPage => integer().nullable()();
  DateTimeColumn get addedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get lastActivityAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {type, externalId},
  ];
}
