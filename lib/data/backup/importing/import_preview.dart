import 'backup_file.dart';
import 'records/backup_item.dart';

/// What to do with titles that differ between the phone and the backup.
enum ImportChoice { keepPhone, useBackup, merge }

/// A title that differs, and why.
class ItemConflict {
  ItemConflict(this.item, this.reason);

  final BackupItem item;
  final String reason;
}

/// What an import would change, shown before anything is saved.
class ImportPreview {
  ImportPreview({
    required this.file,
    required this.phoneItemCount,
    required this.newItems,
    required this.identical,
    required this.conflicts,
  });

  final BackupFile file;
  final int phoneItemCount;
  final List<BackupItem> newItems;
  final int identical;
  final List<ItemConflict> conflicts;

  bool get libraryEmpty => phoneItemCount == 0;
}
