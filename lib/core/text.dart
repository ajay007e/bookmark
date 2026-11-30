/// "Drama, Crime" -> ['Drama', 'Crime']
List<String> splitGenres(String raw) => raw
    .split(',')
    .map((g) => g.trim())
    .where((g) => g.isNotEmpty)
    .toList();

/// [keep], unless it is missing or empty. Then [other].
String? fillBlank(String? keep, String? other) =>
    (keep == null || keep.isEmpty) ? other : keep;

/// The genres of one item exactly as stored, split at the commas. Used for the
/// chips on the detail pages.
List<String> genreTags(String raw) => raw.isEmpty ? [] : raw.split(',');
