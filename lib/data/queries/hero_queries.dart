import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/episode_status.dart';

/// What the Home hero shows.
extension HeroQueries on AppDatabase {
  /// Everything in progress, plus series with a new episode.
  Stream<List<MediaItem>> hero() {
    final query = customSelect(
      'SELECT * FROM media_items '
      'WHERE (type = ? AND status = ?) '
      '   OR (type = ? AND status = ?) '
      '   OR (type = ? AND status IN (?, ?)) '
      'ORDER BY last_activity_at DESC',
      variables: [
        Variable.withInt(MediaType.book.index),
        Variable.withInt(Status.inProgress.index),
        Variable.withInt(MediaType.movie.index),
        Variable.withInt(Status.inProgress.index),
        Variable.withInt(MediaType.series.index),
        Variable.withInt(Status.inProgress.index),
        Variable.withInt(Status.done.index),
      ],
      readsFrom: {mediaItems, episodes},
    );

    return query.watch().asyncMap((rows) async {
      final now = DateTime.now();
      final shown = <MediaItem>[];
      for (final row in rows) {
        final item = mediaItems.map(row.data);
        if (item.type == MediaType.series) {
          final eps = await episodesOf(item.id);
          final hasNext = eps.any((e) => !e.watched && e.hasAiredBy(now));
          if (!hasNext) continue;
        }
        shown.add(item);
      }
      return shown;
    });
  }

  /// Movies in Want to watch for the Home hero, newest added first.
  Stream<List<MediaItem>> wantMoviesForHero({int limit = 10}) =>
      (select(mediaItems)
            ..where(
              (t) =>
                  t.type.equalsValue(MediaType.movie) &
                  t.status.equalsValue(Status.want),
            )
            ..orderBy([(t) => OrderingTerm.desc(t.addedAt)])
            ..limit(limit))
          .watch();
}
