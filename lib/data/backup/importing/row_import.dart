import 'package:drift/drift.dart' show Value, InsertMode;

import '../../database/app_database.dart';
import 'backup_file.dart';
import 'backup_keys.dart';
import 'records/backup_episode.dart';
import 'records/backup_item.dart';
import 'records/backup_log.dart';
import 'records/backup_read_log.dart';

/// Adds titles, episodes and history from a backup.
extension ImportRows on AppDatabase {
  Future<int> insertBackupItem(BackupFile f, BackupItem b) async {
    final id = await into(mediaItems).insert(
      MediaItemsCompanion.insert(
        type: b.type,
        externalId: b.externalId,
        title: b.title,
        posterUrl: Value(b.posterUrl),
        overview: Value(b.overview),
        year: Value(b.year),
        genres: Value(b.genres),
        status: Value(b.status),
        rating: Value(b.rating),
        runtime: Value(b.runtime),
        ongoing: Value(b.ongoing),
        author: Value(b.author),
        pageCount: Value(b.pageCount),
        currentPage: Value(b.currentPage),
        progressUnit: Value(b.progressUnit),
        dropReason: Value(b.dropReason),
        droppedAtPage: Value(b.droppedAtPage),
        addedAt: Value(b.addedAt),
        lastActivityAt: Value(b.lastActivityAt),
      ),
    );
    await addMissingEpisodes(
      f.episodesBySeries[b.id] ?? const [],
      id,
      const {},
    );
    await importWatchLogs(f, b.id, id);
    await importReadLogs(f, b.id, id);
    return id;
  }

  Future<void> addMissingEpisodes(
    List<BackupEpisode> list,
    int seriesId,
    Set<String> have,
  ) async {
    final rows = [
      for (final e in list)
        if (!have.contains(episodeKey(e.seasonNumber, e.episodeNumber)))
          EpisodesCompanion.insert(
            seriesId: seriesId,
            seasonNumber: e.seasonNumber,
            episodeNumber: e.episodeNumber,
            title: Value(e.title),
            airDate: Value(e.airDate),
            runtime: Value(e.runtime),
            watched: Value(e.watched),
            watchedAt: Value(e.watchedAt),
          ),
    ];
    if (rows.isEmpty) return;
    await batch(
      (x) => x.insertAll(episodes, rows, mode: InsertMode.insertOrIgnore),
    );
  }

  Future<Set<String>> phoneLogKeys(int itemId) async {
    final eps = await episodesOf(itemId);
    final keyById = {
      for (final e in eps) e.id: episodeKey(e.seasonNumber, e.episodeNumber),
    };
    final logs = await (select(
      watchLogs,
    )..where((l) => l.itemId.equals(itemId))).get();
    return {
      for (final l in logs)
        watchLogKey(
          l.episodeId == null ? '-' : (keyById[l.episodeId] ?? '?'),
          l.watchedAt,
          l.counted,
          l.minutes,
        ),
    };
  }

  Future<Set<String>> phoneReadKeys(int itemId) async {
    final rows = await (select(
      readingLogs,
    )..where((l) => l.itemId.equals(itemId))).get();
    return {
      for (final l in rows)
        readLogKey(l.readAt, l.fromPage, l.toPage, l.minutes),
    };
  }

  Future<void> importWatchLogs(
    BackupFile f,
    int backupItemId,
    int phoneItemId, {
    Set<String> existing = const {},
    bool Function(String epKey)? allow,
  }) async {
    final rows = await episodesOf(phoneItemId);
    final idByKey = {
      for (final e in rows) episodeKey(e.seasonNumber, e.episodeNumber): e.id,
    };
    final seen = {...existing};
    final toAdd = <WatchLogsCompanion>[];

    for (final l in f.logsByItem[backupItemId] ?? const <BackupLog>[]) {
      final ek = f.logEpKey(l);
      if (ek == null) continue;
      if (allow != null && !allow(ek)) continue;
      int? phoneEp;
      if (ek != '-') {
        phoneEp = idByKey[ek];
        if (phoneEp == null) continue;
      }
      if (!seen.add(watchLogKey(ek, l.watchedAt, l.counted, l.minutes))) {
        continue;
      }
      toAdd.add(
        WatchLogsCompanion.insert(
          itemId: phoneItemId,
          watchedAt: l.watchedAt,
          episodeId: Value(phoneEp),
          counted: Value(l.counted),
          minutes: Value(l.minutes),
        ),
      );
    }
    if (toAdd.isNotEmpty) await batch((x) => x.insertAll(watchLogs, toAdd));
  }

  Future<void> importReadLogs(
    BackupFile f,
    int backupItemId,
    int phoneItemId, {
    Set<String> existing = const {},
  }) async {
    final seen = {...existing};
    final toAdd = <ReadingLogsCompanion>[];
    for (final l in f.readLogsByItem[backupItemId] ?? const <BackupReadLog>[]) {
      if (!seen.add(readLogKey(l.readAt, l.fromPage, l.toPage, l.minutes))) {
        continue;
      }
      toAdd.add(
        ReadingLogsCompanion.insert(
          itemId: phoneItemId,
          readAt: l.readAt,
          fromPage: l.fromPage,
          toPage: l.toPage,
          pages: Value(l.pages),
          minutes: Value(l.minutes),
          inPercent: Value(l.inPercent),
        ),
      );
    }
    if (toAdd.isNotEmpty) await batch((x) => x.insertAll(readingLogs, toAdd));
  }
}
