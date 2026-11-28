import '../../data/database/app_database.dart';

/// The calendar day of [d] in local time (the clock time is dropped).
DateTime _dayOf(DateTime d) {
  final local = d.toLocal();
  return DateTime(local.year, local.month, local.day);
}

/// True when [e] should be announced:
/// - it has an air date (no date = never),
/// - that day has arrived (today counts), and
/// - it is later than the day of the previous check.
/// TMDB only gives a date, so days are compared, not times.
bool airedSinceLastCheck(Episode e, DateTime since, DateTime now) {
  final airDate = e.airDate;
  if (airDate == null) return false;
  final day = _dayOf(airDate);
  return day.isAfter(_dayOf(since)) && !day.isAfter(_dayOf(now));
}
