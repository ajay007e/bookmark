import 'dart:math' as math;

import '../../models/stats/stats_period.dart';
import '../../models/stats/stats_summary.dart';

/// An amount (minutes or pages) at a moment in time.
typedef StatPoint = ({DateTime at, int value});

/// Adds the points up into the bars of the chosen period.
List<StatBar> buildBars(
  List<StatPoint> points,
  StatsPeriod period,
  DateTime now,
) {
  final List<String> labels;
  final int Function(DateTime) indexOf;

  switch (period) {
    case StatsPeriod.week:
      final start = DateTime.utc(
        now.year,
        now.month,
        now.day - (now.weekday - 1),
      );
      labels = const ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
      indexOf = (d) =>
          DateTime.utc(d.year, d.month, d.day).difference(start).inDays;
    case StatsPeriod.month:
      final days = DateTime(now.year, now.month + 1, 0).day;
      labels = [
        for (var i = 1; i <= days; i++) (i == 1 || i % 5 == 0) ? '$i' : '',
      ];
      indexOf = (d) => d.day - 1;
    case StatsPeriod.year:
      labels = const [
        'J',
        'F',
        'M',
        'A',
        'M',
        'J',
        'J',
        'A',
        'S',
        'O',
        'N',
        'D',
      ];
      indexOf = (d) => d.month - 1;
    case StatsPeriod.all:
      final first = points.isEmpty
          ? now.year
          : points.map((p) => p.at.year).reduce(math.min);
      final count = now.year - first + 1;
      labels = [
        for (var i = 0; i < count; i++)
          "'${((first + i) % 100).toString().padLeft(2, '0')}",
      ];
      indexOf = (d) => d.year - first;
  }

  final values = List<int>.filled(labels.length, 0);
  for (final p in points) {
    final i = indexOf(p.at);
    if (i >= 0 && i < values.length) values[i] += p.value;
  }
  return [
    for (var i = 0; i < labels.length; i++) StatBar(labels[i], values[i]),
  ];
}
