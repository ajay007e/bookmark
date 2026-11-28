import 'tmdb_json.dart';

/// The user's region first, then the US.
List<String> _countries(String region) =>
    region == 'US' ? const ['US'] : [region, 'US'];

/// Earliest cinema release in [region], then the US. Falls back to
/// TMDB's general release date (without a country).
({DateTime? date, String? country}) tmdbRelease(
  Map<String, dynamic> movie,
  String region,
) {
  DateTime? day(String? s) => (s == null || s.length < 10)
      ? null
      : DateTime.tryParse(s.substring(0, 10));

  final results = tmdbList((movie['release_dates'] as Map?)?['results']);

  for (final country in _countries(region)) {
    DateTime? best;
    for (final r in results.where((r) => r['iso_3166_1'] == country)) {
      for (final d in tmdbList(r['release_dates'])) {
        final type = d['type']; // 2 and 3 are cinema releases
        if (type != 2 && type != 3) continue;
        final date = day(d['release_date'] as String?);
        if (date != null && (best == null || date.isBefore(best))) best = date;
      }
    }
    if (best != null) return (date: best, country: country);
  }
  return (date: day(movie['release_date'] as String?), country: null);
}

/// First movie age rating found for [region], then the US.
String? tmdbCertification(dynamic releaseDates, String region) {
  final results = tmdbList((releaseDates as Map?)?['results']);
  for (final country in _countries(region)) {
    for (final r in results.where((r) => r['iso_3166_1'] == country)) {
      for (final d in tmdbList(r['release_dates'])) {
        final certification = tmdbText(d['certification']);
        if (certification != null) return certification;
      }
    }
  }
  return null;
}

/// The series age rating for [region], then the US.
String? tmdbTvRating(dynamic contentRatings, String region) {
  final results = tmdbList((contentRatings as Map?)?['results']);
  for (final country in _countries(region)) {
    for (final r in results.where((r) => r['iso_3166_1'] == country)) {
      final rating = tmdbText(r['rating']);
      if (rating != null) return rating;
    }
  }
  return null;
}
