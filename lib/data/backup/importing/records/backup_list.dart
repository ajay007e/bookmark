import '../json_fields.dart';

/// A custom list as saved in a backup.
class BackupList {
  BackupList(Map<String, dynamic> j)
      : id = requireField<int>(j, 'id'),
        name = requireField<String>(j, 'name');

  final int id;
  final String name;
}
