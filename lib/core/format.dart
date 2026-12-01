const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

/// 8 Jul 2010
String formatDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

/// Thu 8 Jul
String formatDay(DateTime d) =>
    '${_weekdays[d.weekday - 1]} ${d.day} ${_months[d.month - 1]}';

/// 148 -> "2h 28m"
String formatMinutes(int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  if (h == 0) return '${m}m';
  return m == 0 ? '${h}h' : '${h}h ${m}m';
}

/// 15 -> "15 seconds", 60 -> "1 minute"
String secondsLabel(int seconds) =>
    seconds == 60 ? '1 minute' : '$seconds seconds';

/// A setting choice, for example "1 minute", "15 minutes" or "1 hour".
String minutesLabel(int minutes) {
  if (minutes == 60) return '1 hour';
  return minutes == 1 ? '1 minute' : '$minutes minutes';
}
