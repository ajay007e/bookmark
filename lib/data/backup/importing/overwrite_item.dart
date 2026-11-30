import 'package:drift/drift.dart' show Value;

import '../../../core/text.dart';
import '../../database/app_database.dart';
import '../../database/episode_status.dart';
import 'backup_file.dart';
import 'backup_keys.dart';
import 'records/backup_episode.dart';
import 'records/backup_item.dart';
import 'row_import.dart';

/// "Use backup": the backup replaces the phone.
extension ImportOverwrite on AppDatabase {
  Future<void> overwriteWithBackup(
    BackupFile f,
    BackupItem b,
    MediaItem p,
  ) async {
    final series = p.type == MediaType.series;
    final isBook = p.type == MediaType.book;
    final bEps = f.episodesBySeries[b.id] ?? const <BackupEpisode>[];
    final bByKey = {
      for (final e in bEps) episodeKey(e.seasonNumber, e.episodeNumber): e,
    };
    final pEps = await episodesOf(p.id);

    for (final e in pEps) {
      final be = bByKey[episodeKey(e.seasonNumber, e.episodeNumber)];
      final watched = be?.watched ?? false;
      final watchedAt = watched ? be?.watchedAt : null;
      if (e.watched != watched || e.watchedAt != watchedAt) {
        await (update(episodes)..where((t) => t.id.equals(e.id))).write(
          EpisodesCompanion(
            watched: Value(watched),
            watchedAt: Value(watchedAt),
          ),
        );
      }
    }
    await addMissingEpisodes(bEps, p.id, {
      for (final e in pEps) episodeKey(e.seasonNumber, e.episodeNumber),
    });

    await (delete(watchLogs)..where((l) => l.itemId.equals(p.id))).go();
    await importWatchLogs(f, b.id, p.id);

    if (isBook && f.hasReadingLogs) {
      await (delete(readingLogs)..where((l) => l.itemId.equals(p.id))).go();
      await importReadLogs(f, b.id, p.id);
    }

    final status = series
        ? seriesStatusFor(p.ongoing ?? b.ongoing, await episodesOf(p.id))
        : b.status;
    final dropped = status == Status.dropped;

    await (update(mediaItems)..where((t) => t.id.equals(p.id))).write(
      MediaItemsCompanion(
        status: Value(status),
        dropReason: Value(dropped ? b.dropReason : null),
        droppedAtPage: Value(dropped ? b.droppedAtPage : null),
        posterUrl: Value(fillBlank(b.posterUrl, p.posterUrl)),
        overview: Value(fillBlank(b.overview, p.overview)),
        year: Value(b.year ?? p.year),
        genres: Value(fillBlank(b.genres, p.genres) ?? ''),
        runtime: Value(b.runtime ?? p.runtime),
        ongoing: Value(p.ongoing ?? b.ongoing),
        author: Value(fillBlank(b.author, p.author)),
        pageCount: Value(b.pageCount ?? p.pageCount),
        currentPage: isBook ? Value(b.currentPage) : const Value.absent(),
        progressUnit: isBook
            ? Value(b.progressUnit ?? p.progressUnit)
            : const Value.absent(),
        addedAt: Value(b.addedAt),
        lastActivityAt: Value(b.lastActivityAt),
      ),
    );
  }
}
