import '../../../../data/database/app_database.dart';

/// "Page 120 of 300 (40%)", or "40% (about page 120 of 300)".
/// [pageCount] is always set when [unit] is pages.
String progressValueLabel(ProgressUnit unit, int value, int? pageCount) {
  if (unit == ProgressUnit.pages) {
    final pct = (value * 100 / pageCount!).round();
    return 'Page $value of $pageCount ($pct%)';
  }
  if (pageCount == null) return '$value%';
  final page = convertValue(
    value,
    ProgressUnit.percent,
    ProgressUnit.pages,
    pageCount,
  );
  return '$value% (about page $page of $pageCount)';
}
