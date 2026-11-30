import 'package:drift/drift.dart' show Value;

import '../../../core/text.dart';
import '../../database/app_database.dart';
import '../../database/episode_status.dart';
import 'backup_file.dart';
import 'backup_keys.dart';
import 'records/backup_episode.dart';
import 'records/backup_item.dart';
import 'row_import.dart';

/// "Merge": keeps the history of both sides.
extension ImportMerge on AppDatabase {
  Future<void> mergeBackupItem(BackupFile f, BackupItem b, MediaItem p) async {
    final series = p.type == MediaType.series;
    final isBook = p.type == MediaType.book;
    final bEps = f.episodesBySeries[b.id] ?? const <BackupEpisode>[];
    final pEps = await episodesOf(p.id);
    final pByKey = {
      for (final e in pEps) episodeKey(e.seasonNumber, e.episodeNumber): e,
    };

    for (final e in bEps) {
      final old = pByKey[episodeKey(e.seasonNumber, e.episodeNumber)];
      if (old != null && e.watched && !old.watched) {
        await (update(episodes)..where((t) => t.id.equals(old.id))).write(
          EpisodesCompanion(
            watched: const Value(true),
            watchedAt: Value(e.watchedAt),
          ),
        );
      }
    }
    await addMissingEpisodes(bEps, p.id, pByKey.keys.toSet());

    final backupNewer = b.lastActivityAt.isAfter(p.lastActivityAt);
    var status = backupNewer ? b.status : p.status;
    final ongoing = p.ongoing ?? b.ongoing;
    if (series) status = seriesStatusFor(ongoing, await episodesOf(p.id));
    final dropped = status == Status.dropped;

    await (update(mediaItems)..where((t) => t.id.equals(p.id))).write(
      MediaItemsCompanion(
        status: Value(status),
        dropReason: Value(
          dropped ? (backupNewer ? b.dropReason : p.dropReason) : null,
        ),
        droppedAtPage: Value(
          dropped ? (backupNewer ? b.droppedAtPage : p.droppedAtPage) : null,
        ),
        posterUrl: Value(fillBlank(p.posterUrl, b.posterUrl)),
        overview: Value(fillBlank(p.overview, b.overview)),
        year: Value(p.year ?? b.year),
        genres: Value(fillBlank(p.genres, b.genres) ?? ''),
        runtime: Value(p.runtime ?? b.runtime),
        ongoing: Value(ongoing),
        author: Value(fillBlank(p.author, b.author)),
        pageCount: Value(
          backupNewer
              ? (b.pageCount ?? p.pageCount)
              : (p.pageCount ?? b.pageCount),
        ),
        currentPage: isBook
            ? Value(backupNewer ? b.currentPage : p.currentPage)
            : const Value.absent(),
        progressUnit: isBook
            ? Value(
                backupNewer
                    ? (b.progressUnit ?? p.progressUnit)
                    : (p.progressUnit ?? b.progressUnit),
              )
            : const Value.absent(),
        addedAt: Value(b.addedAt.isBefore(p.addedAt) ? b.addedAt : p.addedAt),
        lastActivityAt: Value(
          b.lastActivityAt.isAfter(p.lastActivityAt)
              ? b.lastActivityAt
              : p.lastActivityAt,
        ),
      ),
    );

    final existing = await phoneLogKeys(p.id);
    if (series) {
      final watchedKeys = {
        for (final e in await episodesOf(p.id))
          if (e.watched) episodeKey(e.seasonNumber, e.episodeNumber),
      };
      await importWatchLogs(
        f,
        b.id,
        p.id,
        existing: existing,
        allow: watchedKeys.contains,
      );
    } else {
      await importWatchLogs(
        f,
        b.id,
        p.id,
        existing: existing,
        allow: (_) => status == Status.done,
      );
    }

    if (isBook && f.hasReadingLogs && status != Status.want) {
      await importReadLogs(f, b.id, p.id, existing: await phoneReadKeys(p.id));
    }
  }
}
