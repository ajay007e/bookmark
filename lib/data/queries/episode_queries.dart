import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/episode_status.dart';

/// Episodes of a series and their watched ticks.
extension EpisodeQueries on AppDatabase {
  Stream<List<Episode>> watchEpisodes(int seriesId) =>
      (select(episodes)
            ..where((e) => e.seriesId.equals(seriesId))
            ..orderBy([
              (e) => OrderingTerm.asc(e.seasonNumber),
              (e) => OrderingTerm.asc(e.episodeNumber),
            ]))
          .watch();

  Future<List<Episode>> episodesOf(int seriesId) =>
      (select(episodes)..where((e) => e.seriesId.equals(seriesId))).get();

  Future<void> insertEpisodes(List<EpisodesCompanion> list) => batch(
    (b) => b.insertAll(episodes, list, mode: InsertMode.insertOrIgnore),
  );

  Future<void> setEpisodesWatched(
    int seriesId,
    Iterable<int> ids,
    bool watched, {
    bool counted = true,
  }) async {
    if (ids.isEmpty) return;
    await transaction(() async {
      final now = DateTime.now();
      if (watched) {
        final series = await (select(
          mediaItems,
        )..where((t) => t.id.equals(seriesId))).getSingle();
        final rows = await (select(
          episodes,
        )..where((e) => e.id.isIn(ids))).get();
        await batch(
          (b) => b.insertAll(watchLogs, [
            for (final e in rows.where((e) => !e.watched))
              WatchLogsCompanion.insert(
                itemId: seriesId,
                watchedAt: now,
                episodeId: Value(e.id),
                counted: Value(counted),
                minutes: Value(e.runtime ?? series.runtime),
              ),
          ]),
        );
      } else {
        await (delete(watchLogs)..where((l) => l.episodeId.isIn(ids))).go();
      }
      await (update(episodes)..where((e) => e.id.isIn(ids))).write(
        EpisodesCompanion(
          watched: Value(watched),
          watchedAt: Value(watched ? now : null),
        ),
      );
      await refreshSeriesStatus(seriesId, touch: watched && counted);
    });
  }

  Future<void> clearSeriesProgress(int seriesId) => transaction(() async {
    await (delete(watchLogs)..where((l) => l.itemId.equals(seriesId))).go();
    await (update(episodes)..where((e) => e.seriesId.equals(seriesId))).write(
      EpisodesCompanion(
        watched: const Value(false),
        watchedAt: const Value(null),
      ),
    );
    await refreshSeriesStatus(seriesId, touch: false);
  });

  Future<void> fillEpisodeRuntimes(
    int seriesId,
    int season,
    Map<int, int> runtimes,
  ) => batch((b) {
    runtimes.forEach((number, minutes) {
      b.update(
        episodes,
        EpisodesCompanion(runtime: Value(minutes)),
        where: (e) =>
            e.seriesId.equals(seriesId) &
            e.seasonNumber.equals(season) &
            e.episodeNumber.equals(number) &
            e.runtime.isNull(),
      );
    });
  });

  /// Updates the series status after its episodes changed.
  Future<void> refreshSeriesStatus(int seriesId, {required bool touch}) async {
    final series = await (select(
      mediaItems,
    )..where((t) => t.id.equals(seriesId))).getSingleOrNull();
    if (series == null) return;

    final status = seriesStatusFor(series.ongoing, await episodesOf(seriesId));

    await (update(mediaItems)..where((t) => t.id.equals(seriesId))).write(
      MediaItemsCompanion(
        status: Value(status),
        lastActivityAt: touch ? Value(DateTime.now()) : const Value.absent(),
      ),
    );
  }
}
