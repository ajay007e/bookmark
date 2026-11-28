import '../json_fields.dart';

/// A reading log as saved in a backup.
class BackupReadLog {
  BackupReadLog(Map<String, dynamic> j)
      : itemId = requireField<int>(j, 'itemId'),
        readAt = DateTime.parse(requireField<String>(j, 'readAt')),
        fromPage = optionalField<int>(j, 'fromPage') ?? 0,
        toPage = optionalField<int>(j, 'toPage') ?? 0,
        pages = optionalField<int>(j, 'pages'),
        minutes = optionalField<int>(j, 'minutes'),
        inPercent = optionalField<bool>(j, 'inPercent') ?? false;

  final int itemId;
  final DateTime readAt;
  final int fromPage;
  final int toPage;
  final int? pages;
  final int? minutes;
  final bool inPercent;
}
