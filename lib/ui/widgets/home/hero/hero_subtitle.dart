import '../../../../data/database/app_database.dart';
import '../../../../data/database/episode_status.dart';

/// The small line above the title on a carousel card.
String heroSubtitle(MediaItem item, List<Episode> episodes, DateTime now) {
  if (item.type == MediaType.series) {
    final hasNew =
        item.status == Status.done ||
        episodes.any(
          (e) =>
              !e.watched &&
              e.hasAiredBy(now) &&
              e.airDate!.isAfter(item.lastActivityAt),
        );
    if (hasNew) return 'New episode available';
  }
  return switch (item.type) {
    MediaType.book => 'Reading',
    MediaType.movie =>
      item.status == Status.want ? 'Want to watch' : 'Watching',
    MediaType.series => 'Up next',
  };
}
