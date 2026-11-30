import '../../data/database/app_database.dart';
import '../../data/database/episode_status.dart';

/// The furthest episode you have ticked, or null when none are ticked.
Episode? lastWatchedEpisode(List<Episode> eps) {
  Episode? best;
  for (final e in eps) {
    if (!e.watched) continue;
    if (best == null || e.seriesOrder > best.seriesOrder) best = e;
  }
  return best;
}
