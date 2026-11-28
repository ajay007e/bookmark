import 'package:drift/drift.dart';

import '../database/app_database.dart';

/// Series details that are refreshed from TMDB.
extension SeriesQueries on AppDatabase {
  Future<List<MediaItem>> allSeries() => (select(mediaItems)
    ..where((t) => t.type.equalsValue(MediaType.series)))
      .get();

  Future<void> saveMeta(int id, {int? runtime, bool? ongoing}) async {
    if (runtime == null && ongoing == null) return;
    await (update(mediaItems)..where((t) => t.id.equals(id))).write(
      MediaItemsCompanion(
        runtime: runtime == null ? const Value.absent() : Value(runtime),
        ongoing: ongoing == null ? const Value.absent() : Value(ongoing),
      ),
    );
    if (ongoing != null) await _refreshIfStarted(id);
  }

  Future<int> applySeriesRefresh(
      int seriesId, {
        required String genres,
        int? runtime,
        bool? ongoing,
        required List<EpisodesCompanion> fresh,
      }) =>
      transaction(() async {
        final saved = {
          for (final e in await episodesOf(seriesId))
            (e.seasonNumber, e.episodeNumber): e,
        };

        final toAdd = <EpisodesCompanion>[];
        final toUpdate = <int, EpisodesCompanion>{};
        for (final c in fresh) {
          final old = saved[(c.seasonNumber.value, c.episodeNumber.value)];
          if (old == null) {
            toAdd.add(c);
            continue;
          }
          final newTitle = c.title.value ?? old.title;
          final newAir = c.airDate.value ?? old.airDate;
          final newRuntime = c.runtime.value ?? old.runtime;
          if (newTitle != old.title ||
              newAir != old.airDate ||
              newRuntime != old.runtime) {
            toUpdate[old.id] = EpisodesCompanion(
              title: Value(newTitle),
              airDate: Value(newAir),
              runtime: Value(newRuntime),
            );
          }
        }

        await batch((b) {
          b.insertAll(episodes, toAdd, mode: InsertMode.insertOrIgnore);
          toUpdate.forEach((id, companion) {
            b.update(episodes, companion, where: (e) => e.id.equals(id));
          });
        });

        await (update(mediaItems)..where((t) => t.id.equals(seriesId))).write(
          MediaItemsCompanion(
            genres: genres.isEmpty ? const Value.absent() : Value(genres),
            runtime: runtime == null ? const Value.absent() : Value(runtime),
            ongoing: ongoing == null ? const Value.absent() : Value(ongoing),
          ),
        );

        await _refreshIfStarted(seriesId);

        return toAdd.length;
      });

  /// A series with no ticked episode keeps the status the user gave it.
  Future<void> _refreshIfStarted(int seriesId) async {
    final ticked = await (select(episodes)
      ..where((e) => e.seriesId.equals(seriesId) & e.watched.equals(true))
      ..limit(1))
        .get();
    if (ticked.isNotEmpty) await refreshSeriesStatus(seriesId, touch: false);
  }
}
