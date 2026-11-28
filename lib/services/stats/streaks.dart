import 'dart:math' as math;

/// Counts runs of days in a row. The current run may end today or yesterday.
({int current, int longest}) countStreaks(Set<DateTime> days, DateTime now) {
  if (days.isEmpty) return (current: 0, longest: 0);

  final sorted = days.toList()..sort();
  var longest = 1;
  var run = 1;
  for (var i = 1; i < sorted.length; i++) {
    final prev = sorted[i - 1];
    final next = DateTime(prev.year, prev.month, prev.day + 1);
    run = sorted[i] == next ? run + 1 : 1;
    longest = math.max(longest, run);
  }

  var cursor = DateTime(now.year, now.month, now.day);
  if (!days.contains(cursor)) {
    cursor = DateTime(cursor.year, cursor.month, cursor.day - 1);
  }
  var current = 0;
  while (days.contains(cursor)) {
    current++;
    cursor = DateTime(cursor.year, cursor.month, cursor.day - 1);
  }
  return (current: current, longest: longest);
}
