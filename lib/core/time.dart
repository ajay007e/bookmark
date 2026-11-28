/// Whole minutes between two moments, rounded.
int minutesBetween(DateTime from, DateTime to) =>
    (to.difference(from).inSeconds / 60).round();
