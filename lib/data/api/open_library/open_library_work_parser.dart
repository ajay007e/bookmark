// Reading the work and ratings answers of one book.

typedef BookRating = ({double? average, int count});

const BookRating noRating = (average: null, count: 0);

BookRating openLibraryRating(dynamic data) {
  final summary = (data['summary'] as Map?) ?? const {};
  return (
    average: (summary['average'] as num?)?.toDouble(),
    count: (summary['count'] as num?)?.toInt() ?? 0,
  );
}

/// Up to 8 short subjects of a work.
List<String> openLibrarySubjects(Map<String, dynamic> work) =>
    ((work['subjects'] as List?) ?? const [])
        .whereType<String>()
        .where((s) => s.length <= 28)
        .take(8)
        .toList();

/// Open Library descriptions are either a string or {type, value}, and often
/// end with a "----------" section of links. Keep only the main text.
String? openLibraryDescription(dynamic d) {
  var text = d is Map ? d['value'] : d;
  if (text is! String) return null;
  text = text.split(RegExp(r'\r?\n\s*-{5,}')).first;
  text = text.replaceAllMapped(
    RegExp(r'\[([^\]]+)\]\([^)]*\)'),
    (m) => m[1]!,
  );
  text = text.trim();
  return text.isEmpty ? null : text;
}
