import 'app_database.dart';

/// Converts a position between pages and percent.
int convertValue(int value, ProgressUnit from, ProgressUnit to, int? pageCount) {
  if (from == to || pageCount == null || pageCount <= 0) return value;
  if (to == ProgressUnit.percent) {
    return (value * 100 / pageCount).round().clamp(0, 100).toInt();
  }
  return (value * pageCount / 100).round().clamp(0, pageCount).toInt();
}

/// Reading progress of a book.
extension BookProgress on MediaItem {
  bool get hasPages => (pageCount ?? 0) > 0;

  ProgressUnit get unit => !hasPages
      ? ProgressUnit.percent
      : (progressUnit ?? ProgressUnit.pages);

  int get progressMax => unit == ProgressUnit.pages ? pageCount! : 100;

  /// How far through the book, from 0 to 1, for progress bars.
  double get progressFraction => progressMax == 0
      ? 0.0
      : (currentPage / progressMax).clamp(0.0, 1.0);

  int get percentDone => progressMax == 0
      ? 0
      : (currentPage * 100 / progressMax).round().clamp(0, 100).toInt();

  int? get pagesNow {
    if (!hasPages || currentPage == 0) return null;
    return unit == ProgressUnit.pages
        ? currentPage
        : (currentPage * pageCount! / 100).round();
  }
}
