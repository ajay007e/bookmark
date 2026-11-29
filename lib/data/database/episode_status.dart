import 'app_database.dart';

extension EpisodeAiring on Episode {
  /// True when the episode has a known air date that is not after [time].
  bool hasAiredBy(DateTime time) => airDate != null && !airDate!.isAfter(time);

  /// Orders episodes across seasons: season 2 episode 3 gives 20003.
  int get seriesOrder => seasonNumber * 10000 + episodeNumber;
}

/// The status of a series, worked out from its ticked episodes. A series
/// that is still running (or unknown) never becomes done.
Status seriesStatusFor(bool? ongoing, List<Episode> episodes) {
  final now = DateTime.now();
  final watched = episodes.where((e) => e.watched).length;
  final unwatchedAired = episodes
      .where((e) => !e.watched && e.hasAiredBy(now))
      .length;
  if (watched == 0) return Status.want;
  final running = ongoing ?? true;
  return (!running && unwatchedAired == 0) ? Status.done : Status.inProgress;
}
