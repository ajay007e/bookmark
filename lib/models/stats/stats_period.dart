/// The time range shown on the Stats page.
enum StatsPeriod {
  week('Week', 'This week'),
  month('Month', 'This month'),
  year('Year', 'This year'),
  all('All time', 'All time');

  const StatsPeriod(this.label, this.heading);

  final String label;
  final String heading;

  /// The first day of the range, or null for all time.
  DateTime? get since {
    final n = DateTime.now();
    return switch (this) {
      StatsPeriod.week => DateTime(n.year, n.month, n.day - (n.weekday - 1)),
      StatsPeriod.month => DateTime(n.year, n.month),
      StatsPeriod.year => DateTime(n.year),
      StatsPeriod.all => null,
    };
  }
}
