// Readers for values that TMDB may leave out or send empty.

/// The objects in a JSON list, or an empty list when it is missing.
List<Map<String, dynamic>> tmdbList(dynamic value) =>
    ((value as List?) ?? const []).cast<Map<String, dynamic>>();

/// Trimmed text, or null when empty.
String? tmdbText(dynamic value) {
  final text = (value as String?)?.trim();
  return (text == null || text.isEmpty) ? null : text;
}

DateTime? tmdbDate(dynamic value) {
  final text = value as String?;
  return (text == null || text.isEmpty) ? null : DateTime.tryParse(text);
}

/// A rating out of 10. TMDB sends 0 when nobody has voted.
double? tmdbRating(dynamic value) {
  final vote = (value as num?)?.toDouble();
  return (vote == null || vote == 0) ? null : vote;
}

/// A runtime in minutes. TMDB sends 0 when it is unknown.
int? tmdbMinutes(dynamic value) {
  final n = (value as num?)?.toInt();
  return (n == null || n == 0) ? null : n;
}

/// "2010-07-15" -> 2010
int? tmdbYear(String? date) => (date != null && date.length >= 4)
    ? int.tryParse(date.substring(0, 4))
    : null;

/// "Drama,Crime"
String tmdbGenreNames(dynamic genres) =>
    ((genres as List?) ?? const []).map((g) => (g as Map)['name']).join(',');

/// "en" -> "English", using the title's own list of spoken languages.
String? tmdbLanguage(Map<String, dynamic> data) {
  final code = data['original_language'] as String?;
  if (code == null || code.isEmpty) return null;
  for (final l in tmdbList(data['spoken_languages'])) {
    if (l['iso_639_1'] == code) {
      final name = l['english_name'] as String?;
      if (name != null && name.isNotEmpty) return name;
    }
  }
  return code.toUpperCase();
}
