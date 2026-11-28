import '../../../models/enums.dart';

// Keys that recognise the same title, episode or log on the phone and in a
// backup. Ids differ between phones, so they can't be used.

String itemKey(MediaType t, String externalId) => '${t.name}|$externalId';
String episodeKey(int season, int episode) => '$season:$episode';
String watchLogKey(String ep, DateTime at, bool counted, int? minutes) =>
    '$ep|${at.toUtc().millisecondsSinceEpoch ~/ 1000}|$counted|${minutes ?? ''}';
String readLogKey(DateTime at, int from, int to, int? minutes) =>
    '${at.toUtc().millisecondsSinceEpoch ~/ 1000}|$from|$to|${minutes ?? ''}';

/// Groups a list by an id.
Map<int, List<T>> groupByKey<T>(List<T> list, int Function(T) by) {
  final m = <int, List<T>>{};
  for (final x in list) {
    (m[by(x)] ??= []).add(x);
  }
  return m;
}
