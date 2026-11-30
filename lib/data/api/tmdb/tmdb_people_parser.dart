import '../../../models/detail/cast_member.dart';
import 'tmdb_images.dart';
import 'tmdb_json.dart';

/// The first 15 actors.
List<CastMember> tmdbCast(Map credits) =>
    tmdbList(credits['cast'])
        .take(15)
        .map(
          (c) => CastMember(
            name: (c['name'] as String?) ?? '',
            character: c['character'] as String?,
            photoUrl: tmdbProfile(c['profile_path'] as String?),
          ),
        )
        .toList();

List<String> _names(Iterable<Map<String, dynamic>> people) => people
    .map((p) => (p['name'] as String?) ?? '')
    .where((n) => n.isNotEmpty)
    .toList();

List<String> tmdbDirectors(Map credits) =>
    _names(tmdbList(credits['crew']).where((c) => c['job'] == 'Director'));

/// The creators of a series.
List<String> tmdbCreators(Map<String, dynamic> series) =>
    _names(tmdbList(series['created_by']));

/// Writers, screenplay and story credits (first three names).
List<String> tmdbWriters(Map credits) {
  const jobs = {'Screenplay', 'Writer', 'Story'};
  final names = <String>[];
  for (final c in tmdbList(credits['crew'])) {
    if (!jobs.contains(c['job'])) continue;
    final name = (c['name'] as String?) ?? '';
    if (name.isNotEmpty && !names.contains(name)) names.add(name);
  }
  return names.take(3).toList();
}
