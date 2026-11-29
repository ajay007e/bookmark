import 'dart:math' show max;

import '../../data/database/app_database.dart';
import '../../data/database/episode_status.dart';

/// The episode to watch next: the first aired, unticked episode after the
/// furthest one you have ticked. If there is none after it, the earliest
/// aired, unticked episode. null when you are all caught up.
Episode? nextEpisode(List<Episode> eps, DateTime now) {
  final todo = eps.where((e) => !e.watched && e.hasAiredBy(now)).toList()
    ..sort((a, b) => a.seriesOrder.compareTo(b.seriesOrder));
  if (todo.isEmpty) return null;
  final furthest = eps
      .where((e) => e.watched)
      .map((e) => e.seriesOrder)
      .fold<int>(-1, max);
  return todo.firstWhere(
    (e) => e.seriesOrder > furthest,
    orElse: () => todo.first,
  );
}
