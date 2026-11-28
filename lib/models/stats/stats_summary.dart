/// One bar of the activity chart.
class StatBar {
  const StatBar(this.label, this.value);

  final String label;
  final int value;
}

/// Everything the Stats page shows for one period and filter.
class StatsSummary {
  const StatsSummary({
    required this.entries,
    required this.hasActivity,
    required this.titles,
    required this.minutes,
    required this.movies,
    required this.episodes,
    required this.books,
    required this.movieMinutes,
    required this.seriesMinutes,
    required this.activeDays,
    required this.avgPerDay,
    required this.busiestDay,
    required this.busiestValue,
    required this.bars,
    required this.genres,
    required this.avgMinutes,
    required this.longestTitle,
    required this.longestMinutes,
    required this.topTitle,
    required this.topMinutes,
    required this.pages,
    required this.readingMinutes,
    required this.currentStreak,
    required this.longestStreak,
    required this.topAuthor,
    required this.topAuthorCount,
  });

  final int entries;
  final bool hasActivity;
  final int titles;
  final int minutes;
  final int movies;
  final int episodes;
  final int books;
  final int movieMinutes;
  final int seriesMinutes;
  final int activeDays;
  final int avgPerDay;
  final DateTime? busiestDay;
  final int busiestValue;
  final List<StatBar> bars;
  final List<({String name, int titles})> genres;
  final int avgMinutes;
  final String? longestTitle;
  final int longestMinutes;
  final String? topTitle;
  final int topMinutes;
  final int pages;
  final int readingMinutes;
  final int currentStreak;
  final int longestStreak;
  final String? topAuthor;
  final int topAuthorCount;
}
