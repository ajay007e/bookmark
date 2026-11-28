import 'new_episode_alert.dart';

/// What one refresh run did.
class RefreshReport {
  RefreshReport({this.checked = 0, this.newEpisodes = 0, this.failed = 0});

  int checked; // series successfully refreshed
  int newEpisodes;
  int failed; // series that could not be refreshed (network, TMDB error)
  final List<NewEpisodeAlert> alerts = [];

  int get total => checked + failed;

  /// True only when every series failed, so Android retries later.
  bool get shouldRetry => total > 0 && failed == total;

  @override
  String toString() =>
      'checked $checked, new episodes $newEpisodes, failed $failed, '
      'alerts ${alerts.length}';
}
