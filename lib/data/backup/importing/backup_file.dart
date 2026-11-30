import 'dart:convert';

import '../backup_format.dart';
import 'backup_keys.dart';
import 'json_fields.dart';
import 'records/backup_episode.dart';
import 'records/backup_item.dart';
import 'records/backup_list.dart';
import 'records/backup_log.dart';
import 'records/backup_read_log.dart';

/// A backup file after it was read and checked.
class BackupFile {
  BackupFile._({
    required this.items,
    required this.episodes,
    required this.logs,
    required this.readLogs,
    required this.hasReadingLogs,
    required this.lists,
    required this.entries,
  });

  final List<BackupItem> items;
  final List<BackupEpisode> episodes;
  final List<BackupLog> logs;
  final List<BackupReadLog> readLogs;
  final bool hasReadingLogs;
  final List<BackupList> lists;
  final List<({int listId, int itemId})> entries;

  late final Map<int, List<BackupEpisode>> episodesBySeries = groupByKey(
    episodes,
    (e) => e.seriesId,
  );
  late final Map<int, List<BackupLog>> logsByItem = groupByKey(
    logs,
    (l) => l.itemId,
  );
  late final Map<int, List<BackupReadLog>> readLogsByItem = groupByKey(
    readLogs,
    (l) => l.itemId,
  );
  late final Map<int, String> epKeyById = {
    for (final e in episodes) e.id: episodeKey(e.seasonNumber, e.episodeNumber),
  };

  String? logEpKey(BackupLog l) {
    final id = l.episodeId;
    if (id == null) return '-';
    return epKeyById[id];
  }

  Set<String> logKeys(int itemId) => {
    for (final l in logsByItem[itemId] ?? const <BackupLog>[])
      if (logEpKey(l) != null)
        watchLogKey(logEpKey(l)!, l.watchedAt, l.counted, l.minutes),
  };

  Set<String> readKeys(int itemId) => {
    for (final l in readLogsByItem[itemId] ?? const <BackupReadLog>[])
      readLogKey(l.readAt, l.fromPage, l.toPage, l.minutes),
  };

  static BackupFile parse(String text) {
    final Object? decoded;
    try {
      decoded = jsonDecode(text);
    } on FormatException {
      throw const FormatException('This file is not a valid JSON file.');
    }
    if (decoded is! Map<String, dynamic> || decoded['app'] != 'bookmark') {
      throw const FormatException('This is not a Bookmark backup file.');
    }
    final Map<String, dynamic> root = decoded;

    final format = root['format'];
    if (format is! int) {
      throw const FormatException('This backup has no format version.');
    }
    if (format > backupFormat) {
      throw const FormatException(
        'This backup was made by a newer version of Bookmark. Update the app first.',
      );
    }

    List<T> read<T>(String key, T Function(Map<String, dynamic>) make) {
      final v = root[key];
      if (v == null) return <T>[];
      if (v is! List) throw FormatException('"$key" is not a list.');
      return [for (final e in v) make(e as Map<String, dynamic>)];
    }

    try {
      return BackupFile._(
        items: read('mediaItems', BackupItem.new),
        episodes: read('episodes', BackupEpisode.new),
        logs: read('watchLogs', BackupLog.new),
        readLogs: read('readingLogs', BackupReadLog.new),
        hasReadingLogs: root['readingLogs'] is List,
        lists: read('userLists', BackupList.new),
        entries: read(
          'listEntries',
          (j) => (
            listId: requireField<int>(j, 'listId'),
            itemId: requireField<int>(j, 'itemId'),
          ),
        ),
      );
    } on TypeError {
      throw const FormatException('The backup file is damaged.');
    }
  }
}
