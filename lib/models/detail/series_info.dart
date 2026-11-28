import '../search_result.dart';
import 'cast_member.dart';
import 'season_info.dart';
import 'watch_options.dart';

/// TMDB show status -> is it still running? null when unknown.
bool? showIsOngoing(String? status) => switch (status) {
  'Returning Series' || 'In Production' || 'Planned' || 'Pilot' => true,
  'Ended' || 'Canceled' => false,
  _ => null,
};

/// Extra series details from TMDB.
class SeriesInfo {
  const SeriesInfo({
    this.tagline,
    this.runtime,
    this.voteAverage,
    this.voteCount = 0,
    this.certification,
    this.status,
    this.language,
    this.creators = const [],
    this.cast = const [],
    this.similar = const [],
    this.watch,
    this.seasons = const [],
  });

  final String? tagline;
  final int? runtime; // minutes per episode
  final double? voteAverage; // out of 10
  final int voteCount;
  final String? certification;
  final String? status; // for example "Returning Series" or "Ended"
  final String? language; // original language, for example "English"
  final List<String> creators;
  final List<CastMember> cast;
  final List<SearchResult> similar;
  final WatchOptions? watch;
  final List<SeasonInfo> seasons;

  bool? get ongoing => showIsOngoing(status);
}
