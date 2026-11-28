import 'package:drift/drift.dart' show InsertMode;

import '../../database/app_database.dart';
import 'backup_file.dart';
import 'backup_keys.dart';
import 'import_preview.dart';
import 'import_report.dart';
import 'merge_item.dart';
import 'overwrite_item.dart';
import 'row_import.dart';

/// Writes a backup into the database, all or nothing.
extension ImportApply on AppDatabase {
  Future<ImportReport> applyBackup(ImportPreview pv, ImportChoice choice) =>
      transaction(() async {
        final f = pv.file;
        final report = ImportReport();
        final conflictKeys = {
          for (final c in pv.conflicts)
            itemKey(c.item.type, c.item.externalId),
        };

        final phone = {
          for (final i in await select(mediaItems).get())
            itemKey(i.type, i.externalId): i,
        };

        final idMap = <int, int>{};

        for (final b in f.items) {
          final key = itemKey(b.type, b.externalId);
          final existing = phone[key];
          if (existing == null) {
            idMap[b.id] = await insertBackupItem(f, b);
            report.added++;
            continue;
          }
          idMap[b.id] = existing.id;
          if (!conflictKeys.contains(key)) {
            report.identical++;
            continue;
          }
          switch (choice) {
            case ImportChoice.keepPhone:
              report.kept++;
            case ImportChoice.useBackup:
              await overwriteWithBackup(f, b, existing);
              report.overwritten++;
            case ImportChoice.merge:
              await mergeBackupItem(f, b, existing);
              report.merged++;
          }
        }

        await _importLists(f, idMap, report);

        return report;
      });

  /// Adds missing lists and puts the imported titles in them.
  /// [idMap] turns ids from the backup into ids on the phone.
  Future<void> _importLists(
      BackupFile f,
      Map<int, int> idMap,
      ImportReport report,
      ) async {
    final byName = {
      for (final l in await select(userLists).get())
        l.name.toLowerCase(): l.id,
    };
    final listIdMap = <int, int>{};
    for (final l in f.lists) {
      final name = l.name.trim();
      if (name.isEmpty) continue;
      var id = byName[name.toLowerCase()];
      if (id == null) {
        id = await into(userLists).insert(UserListsCompanion.insert(name: name));
        byName[name.toLowerCase()] = id;
        report.listsAdded++;
      }
      listIdMap[l.id] = id;
    }
    for (final e in f.entries) {
      final listId = listIdMap[e.listId];
      final itemId = idMap[e.itemId];
      if (listId == null || itemId == null) continue;
      await into(listEntries).insert(
        ListEntriesCompanion.insert(listId: listId, itemId: itemId),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }
}
