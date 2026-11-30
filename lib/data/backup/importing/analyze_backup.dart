import '../../../models/labels.dart';
import '../../database/app_database.dart';
import 'backup_file.dart';
import 'backup_keys.dart';
import 'import_preview.dart';
import 'records/backup_episode.dart';
import 'records/backup_item.dart';

/// Compares a backup with the library on the phone.
extension ImportAnalysis on AppDatabase {
  Future<ImportPreview> analyzeBackup(BackupFile f) async {
    final items = await select(mediaItems).get();
    final phoneByKey = {
      for (final i in items) itemKey(i.type, i.externalId): i,
    };

    final allEps = await select(episodes).get();
    final epsByItem = groupByKey(allEps, (e) => e.seriesId);
    final epKeyById = {
      for (final e in allEps) e.id: episodeKey(e.seasonNumber, e.episodeNumber),
    };
    final logKeysByItem = <int, Set<String>>{};
    for (final l in await select(watchLogs).get()) {
      final ep = l.episodeId == null ? '-' : (epKeyById[l.episodeId] ?? '?');
      (logKeysByItem[l.itemId] ??= {}).add(
        watchLogKey(ep, l.watchedAt, l.counted, l.minutes),
      );
    }
    final readKeysByItem = <int, Set<String>>{};
    for (final l in await select(readingLogs).get()) {
      (readKeysByItem[l.itemId] ??= {}).add(
        readLogKey(l.readAt, l.fromPage, l.toPage, l.minutes),
      );
    }

    final newItems = <BackupItem>[];
    final conflicts = <ItemConflict>[];
    var identical = 0;

    for (final b in f.items) {
      final p = phoneByKey[itemKey(b.type, b.externalId)];
      if (p == null) {
        newItems.add(b);
        continue;
      }
      final why = _difference(
        f,
        b,
        p,
        epsByItem[p.id] ?? const <Episode>[],
        logKeysByItem[p.id] ?? const <String>{},
        readKeysByItem[p.id] ?? const <String>{},
      );
      if (why == null) {
        identical++;
      } else {
        conflicts.add(ItemConflict(b, why));
      }
    }

    return ImportPreview(
      file: f,
      phoneItemCount: items.length,
      newItems: newItems,
      identical: identical,
      conflicts: conflicts,
    );
  }

  String? _difference(
    BackupFile f,
    BackupItem b,
    MediaItem p,
    List<Episode> pEps,
    Set<String> pLogs,
    Set<String> pReads,
  ) {
    if (b.status != p.status) {
      return 'Phone: ${statusLabel(p.type, p.status)}, '
          'backup: ${statusLabel(b.type, b.status)}';
    }
    if (b.dropReason != p.dropReason || b.droppedAtPage != p.droppedAtPage) {
      return 'Stop details differ';
    }
    final bw = {
      for (final e in f.episodesBySeries[b.id] ?? const <BackupEpisode>[])
        if (e.watched) episodeKey(e.seasonNumber, e.episodeNumber),
    };
    final pw = {
      for (final e in pEps)
        if (e.watched) episodeKey(e.seasonNumber, e.episodeNumber),
    };
    if (bw.length != pw.length || !bw.containsAll(pw)) {
      return 'Phone: ${pw.length} episodes watched, backup: ${bw.length}';
    }
    final bl = f.logKeys(b.id);
    if (bl.length != pLogs.length || !bl.containsAll(pLogs)) {
      return 'Watch history differs';
    }
    if (f.hasReadingLogs && b.type == MediaType.book) {
      final br = f.readKeys(b.id);
      if (br.length != pReads.length || !br.containsAll(pReads)) {
        return 'Reading history differs';
      }
    }
    return null;
  }
}
