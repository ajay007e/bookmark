import 'package:flutter/foundation.dart';

import '../../data/api/tmdb/tmdb_client.dart';
import '../../data/database/app_database.dart';
import '../notifications/new_episode_notification.dart';
import '../notifications/notification_setup.dart';
import '../preferences/daily_check_store.dart';
import 'episode_refresher.dart';
import 'new_episode_alert.dart';

/// The daily check: refreshes every series and announces new episodes.
/// Returns false when Android should try again later.
Future<bool> runEpisodeCheck() async {
  // Safety net: if the switch is off, do nothing.
  if (!await isDailyCheckEnabled()) {
    debugPrint('[Worker] daily check is off, skipping');
    return true;
  }

  final since = await loadLastCheck();
  final startedAt = DateTime.now();

  // The worker has its own isolate, so it opens its own connection
  // to the same SQLite file.
  final db = AppDatabase();
  try {
    final report = await EpisodeRefresher(db, TmdbClient()).run(since: since);
    debugPrint('[Worker] done: $report');

    await _announce(report.alerts);

    // Only move the "last checked" time forward when nothing failed,
    // so a network hiccup never makes you miss an episode.
    if (report.failed == 0) await saveLastCheck(startedAt);

    // false = Android retries later (only when everything failed).
    return !report.shouldRetry;
  } finally {
    await db.close();
  }
}

Future<void> _announce(List<NewEpisodeAlert> alerts) async {
  if (alerts.isEmpty) return;
  await initNotifications(); // each isolate needs its own setup
  for (final a in alerts) {
    await showNewEpisodes(
      id: a.seriesId,
      title: a.title,
      body: a.body,
      imageUrl: a.imageUrl,
    );
  }
}
