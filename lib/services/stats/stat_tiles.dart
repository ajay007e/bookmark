import '../../core/format.dart';
import '../../models/stats/stat_tile_data.dart';
import '../../models/stats/stats_filter.dart';
import '../../models/stats/stats_summary.dart';

String _time(int minutes) => minutes == 0 ? '-' : formatMinutes(minutes);

/// The small cards for one filter. [dropped] is the number of books marked
/// "did not complete".
List<StatTileData> statTiles(StatsSummary s, StatsFilter filter, int dropped) {
  switch (filter) {
    case StatsFilter.all:
      return [
        StatTileData('Movies', '${s.movies}'),
        StatTileData('Episodes', '${s.episodes}'),
        StatTileData('Books', '${s.books}'),
        StatTileData('Titles', '${s.titles}'),
        StatTileData('Active days', '${s.activeDays}'),
        StatTileData('Avg per active day', _time(s.avgPerDay)),
      ];
    case StatsFilter.movies:
      return [
        StatTileData('Movies watched', '${s.movies}'),
        StatTileData('Different movies', '${s.titles}'),
        StatTileData('Average length', _time(s.avgMinutes)),
        StatTileData(
          'Longest movie',
          _time(s.longestMinutes),
          note: s.longestTitle,
        ),
        StatTileData('Active days', '${s.activeDays}'),
        StatTileData('Avg per active day', _time(s.avgPerDay)),
      ];
    case StatsFilter.series:
      return [
        StatTileData('Episodes watched', '${s.episodes}'),
        StatTileData('Different series', '${s.titles}'),
        StatTileData('Average episode', _time(s.avgMinutes)),
        StatTileData('Most watched', _time(s.topMinutes), note: s.topTitle),
        StatTileData('Active days', '${s.activeDays}'),
        StatTileData('Avg per active day', _time(s.avgPerDay)),
      ];
    case StatsFilter.books:
      return [
        StatTileData('Books read', '${s.books}'),
        StatTileData('Different books', '${s.titles}'),
        StatTileData('Pages read', s.pages == 0 ? '-' : '${s.pages}'),
        StatTileData('Reading days', '${s.activeDays}'),
        StatTileData(
          'Avg pages per day',
          s.avgPerDay == 0 ? '-' : '${s.avgPerDay}',
        ),
        if (s.readingMinutes > 0)
          StatTileData('Reading time', formatMinutes(s.readingMinutes)),
        StatTileData('Current streak', '${s.currentStreak}', note: 'days'),
        StatTileData('Longest streak', '${s.longestStreak}', note: 'days'),
        StatTileData(
          'Most read author',
          s.topAuthor ?? '-',
          note: s.topAuthor == null ? null : '${s.topAuthorCount} read',
        ),
        StatTileData('Did not complete', '$dropped', note: 'all time'),
      ];
  }
}
