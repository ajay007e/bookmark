import '../../data/queries/stats_queries.dart';
import '../../models/enums.dart';
import '../../models/stats/stats_filter.dart';
import '../../models/stats/stats_period.dart';
import '../../models/stats/stats_summary.dart';
import 'stat_bars.dart';
import 'streaks.dart';

/// Turns watch and reading history into the numbers on the Stats page.
StatsSummary buildSummary(
  List<StatEntry> all,
  StatsFilter filter,
  StatsPeriod period,
  DateTime now, {
  List<ReadEntry> reads = const [],
  Set<DateTime> readDays = const {},
}) {
  final list = all.where((e) => filter.accepts(e.type)).toList();
  final bookView = filter == StatsFilter.books;

  var minutes = 0;
  var movies = 0;
  var episodes = 0;
  var books = 0;
  var movieMinutes = 0;
  var seriesMinutes = 0;
  for (final e in list) {
    minutes += e.minutes;
    switch (e.type) {
      case MediaType.movie:
        movies++;
        movieMinutes += e.minutes;
      case MediaType.series:
        episodes++;
        seriesMinutes += e.minutes;
      case MediaType.book:
        books++;
    }
  }
  final titles = {for (final e in list) e.itemId}.length;

  final perDay = <DateTime, int>{};
  var total = 0;
  if (bookView) {
    for (final r in reads) {
      final p = r.pages ?? 0;
      if (p <= 0) continue;
      final d = DateTime(r.readAt.year, r.readAt.month, r.readAt.day);
      perDay[d] = (perDay[d] ?? 0) + p;
      total += p;
    }
  } else {
    for (final e in list) {
      final d = DateTime(e.watchedAt.year, e.watchedAt.month, e.watchedAt.day);
      perDay[d] = (perDay[d] ?? 0) + e.minutes;
      total += e.minutes;
    }
  }
  DateTime? busiestDay;
  var busiestValue = 0;
  for (final entry in perDay.entries) {
    if (entry.value > busiestValue) {
      busiestValue = entry.value;
      busiestDay = entry.key;
    }
  }
  final avgPerDay = perDay.isEmpty ? 0 : (total / perDay.length).round();
  final activeDays = bookView
      ? {
          for (final r in reads)
            DateTime(r.readAt.year, r.readAt.month, r.readAt.day),
        }.length
      : perDay.length;

  final byGenre = <String, Set<int>>{};
  for (final e in list) {
    for (final g in e.genres) {
      (byGenre[g] ??= <int>{}).add(e.itemId);
    }
  }
  final genreList =
      [for (final g in byGenre.entries) (name: g.key, titles: g.value.length)]
        ..sort(
          (a, b) => b.titles != a.titles
              ? b.titles.compareTo(a.titles)
              : a.name.compareTo(b.name),
        );

  final timed = list.where((e) => e.minutes > 0).toList();
  final avgMinutes = timed.isEmpty
      ? 0
      : (timed.fold<int>(0, (s, e) => s + e.minutes) / timed.length).round();

  StatEntry? longest;
  for (final e in timed) {
    if (longest == null || e.minutes > longest.minutes) longest = e;
  }

  final minutesByItem = <int, int>{};
  final titleOf = <int, String>{};
  for (final e in list) {
    if (e.type == MediaType.book) continue;
    minutesByItem[e.itemId] = (minutesByItem[e.itemId] ?? 0) + e.minutes;
    titleOf[e.itemId] = e.title;
  }
  int? topId;
  var topMinutes = 0;
  for (final entry in minutesByItem.entries) {
    if (topId == null || entry.value > topMinutes) {
      topId = entry.key;
      topMinutes = entry.value;
    }
  }

  final byAuthor = <String, int>{};
  for (final e in list) {
    if (e.type != MediaType.book) continue;
    final a = e.author;
    if (a != null && a.isNotEmpty) byAuthor[a] = (byAuthor[a] ?? 0) + 1;
  }
  String? topAuthor;
  var topAuthorCount = 0;
  for (final entry in byAuthor.entries) {
    if (entry.value > topAuthorCount) {
      topAuthor = entry.key;
      topAuthorCount = entry.value;
    }
  }

  final streaks = bookView
      ? countStreaks(readDays, now)
      : (current: 0, longest: 0);
  final points = bookView
      ? <StatPoint>[
          for (final r in reads)
            if ((r.pages ?? 0) > 0) (at: r.readAt, value: r.pages!),
        ]
      : <StatPoint>[for (final e in list) (at: e.watchedAt, value: e.minutes)];

  return StatsSummary(
    entries: list.length,
    hasActivity: bookView
        ? (list.isNotEmpty || reads.isNotEmpty)
        : list.isNotEmpty,
    titles: titles,
    minutes: minutes,
    movies: movies,
    episodes: episodes,
    books: books,
    movieMinutes: movieMinutes,
    seriesMinutes: seriesMinutes,
    activeDays: activeDays,
    avgPerDay: avgPerDay,
    busiestDay: busiestDay,
    busiestValue: busiestValue,
    bars: buildBars(points, period, now),
    genres: genreList.take(8).toList(),
    avgMinutes: avgMinutes,
    longestTitle: longest?.title,
    longestMinutes: longest?.minutes ?? 0,
    topTitle: topId == null ? null : titleOf[topId],
    topMinutes: topMinutes,
    pages: bookView ? total : 0,
    readingMinutes: bookView ? reads.fold<int>(0, (s, r) => s + r.minutes) : 0,
    currentStreak: streaks.current,
    longestStreak: streaks.longest,
    topAuthor: topAuthor,
    topAuthorCount: topAuthorCount,
  );
}
