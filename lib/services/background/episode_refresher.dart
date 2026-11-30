import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';

import '../../data/api/tmdb/tmdb_client.dart';
import '../../data/database/app_database.dart';
import 'aired_since_last_check.dart';
import 'new_episode_alert.dart';
import 'refresh_report.dart';

/// Refreshes details and episodes of every series in the library.
class EpisodeRefresher {
  EpisodeRefresher(this._db, this._tmdb);

  final AppDatabase _db;
  final TmdbClient _tmdb;

  /// [since] is the time of the previous successful check. Unticked
  /// episodes whose air date has arrived since then are reported in `alerts`.
  /// When [since] is null (first run) no alerts are made.
  Future<RefreshReport> run({DateTime? since}) async {
    final report = RefreshReport();
    final now = DateTime.now();
    final library = await _db.allSeries();

    for (final series in library) {
      // One bad series (or a network blip) must not stop the others.
      try {
        final added = await _refresh(series);

        report.checked++;
        report.newEpisodes += added;
        if (added > 0) {
          debugPrint('[Worker] "${series.title}": $added new episode(s)');
        }

        // Only series you follow: Watching or Watched (not wishlist/dropped).
        final following =
            series.status == Status.inProgress || series.status == Status.done;
        if (since != null && following) {
          final alert = await _alertFor(series, since, now);
          if (alert != null) report.alerts.add(alert);
        }
      } catch (e) {
        report.failed++;
        debugPrint('[Worker] "${series.title}" failed: $e');
      }
    }
    return report;
  }

  /// Saves the latest details of one series. Returns how many episodes
  /// were added.
  Future<int> _refresh(MediaItem series) async {
    final details = await _tmdb.seriesDetails(series.externalId);

    return _db.applySeriesRefresh(
      series.id,
      genres: details.genres,
      runtime: details.runtime,
      ongoing: details.ongoing,
      fresh: [
        for (final e in details.episodes)
          EpisodesCompanion.insert(
            seriesId: series.id,
            seasonNumber: e.season,
            episodeNumber: e.number,
            title: Value(e.title),
            airDate: Value(e.airDate),
            runtime: Value(e.runtime),
          ),
      ],
    );
  }

  /// The alert for unticked episodes that aired since [since], or null.
  Future<NewEpisodeAlert?> _alertFor(
    MediaItem series,
    DateTime since,
    DateTime now,
  ) async {
    final fresh =
        (await _db.episodesOf(series.id))
            .where((e) => !e.watched && airedSinceLastCheck(e, since, now))
            .toList()
          ..sort((a, b) {
            final s = a.seasonNumber.compareTo(b.seasonNumber);
            return s != 0 ? s : a.episodeNumber.compareTo(b.episodeNumber);
          });
    if (fresh.isEmpty) return null;

    // Wide image for the notification. Never fails the series:
    // if it can't be fetched, the saved poster is used instead.
    String? image;
    try {
      image = await _tmdb.seriesBackdrop(series.externalId);
    } catch (_) {}
    return NewEpisodeAlert(
      series.id,
      series.title,
      image ?? series.posterUrl,
      fresh,
    );
  }
}
