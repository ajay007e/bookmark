import '../json_fields.dart';

/// A watch log as saved in a backup.
class BackupLog {
  BackupLog(Map<String, dynamic> j)
      : itemId = requireField<int>(j, 'itemId'),
        episodeId = optionalField<int>(j, 'episodeId'),
        watchedAt = DateTime.parse(requireField<String>(j, 'watchedAt')),
        counted = optionalField<bool>(j, 'counted') ?? true,
        minutes = optionalField<int>(j, 'minutes');

  final int itemId;
  final int? episodeId;
  final DateTime watchedAt;
  final bool counted;
  final int? minutes;
}
