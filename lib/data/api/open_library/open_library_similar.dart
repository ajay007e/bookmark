import '../../../models/search_result.dart';

// Subjects that say nothing about the content of a book.
const _skipSubjects = [
  'accessible book',
  'protected daisy',
  'in library',
  'large type',
  'overdrive',
  'open library',
];
const _tooGeneric = [
  'fiction',
  'general',
  'literature',
  'novel',
  'novels',
  'nonfiction',
];

/// The first subject that is specific enough to search for, or null.
String? similarTopic(List<String> subjects) {
  for (final s in subjects) {
    final low = s.toLowerCase();
    if (_skipSubjects.any(low.contains) || _tooGeneric.contains(low)) continue;
    return s.replaceAll('"', '');
  }
  return null;
}

/// Up to 12 books with a cover, without repeats or the book itself.
List<SearchResult> pickSimilar({
  required List<SearchResult> byAuthor,
  required List<SearchResult> byTopic,
  required String workKey,
  required String title,
}) {
  // Author's other books first, then the subject matches, then the rest.
  final ordered = [...byAuthor.take(6), ...byTopic, ...byAuthor.skip(6)];

  final seenKeys = <String>{workKey};
  final seenTitles = <String>{title.toLowerCase()};
  final out = <SearchResult>[];
  for (final r in ordered) {
    if (r.posterUrl == null) continue;
    if (!seenKeys.add(r.externalId)) continue;
    if (!seenTitles.add(r.title.toLowerCase())) continue;
    out.add(r);
    if (out.length == 12) break;
  }
  return out;
}
