import 'package:drift/drift.dart';

import '../../core/text.dart';
import '../database/app_database.dart';

/// Titles grouped by genre.
extension GenreQueries on AppDatabase {
  Stream<List<({String name, int count})>> genreCounts() =>
      select(mediaItems).watch().map((all) {
        final counts = <String, int>{};
        for (final item in all) {
          for (final g in splitGenres(item.genres).toSet()) {
            counts[g] = (counts[g] ?? 0) + 1;
          }
        }
        final list = [
          for (final e in counts.entries) (name: e.key, count: e.value),
        ];
        list.sort(
          (a, b) => b.count != a.count
              ? b.count.compareTo(a.count)
              : a.name.compareTo(b.name),
        );
        return list;
      });

  Stream<List<MediaItem>> byGenre(String genre) =>
      (select(
        mediaItems,
      )..orderBy([(t) => OrderingTerm.desc(t.lastActivityAt)])).watch().map(
        (all) =>
            all.where((i) => splitGenres(i.genres).contains(genre)).toList(),
      );
}
