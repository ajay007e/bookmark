import '../json_fields.dart';

/// An episode as saved in a backup.
class BackupEpisode {
  BackupEpisode(Map<String, dynamic> j)
      : seriesId = requireField<int>(j, 'seriesId'),
        seasonNumber = requireField<int>(j, 'seasonNumber'),
        episodeNumber = requireField<int>(j, 'episodeNumber'),
        id = requireField<int>(j, 'id'),
        title = optionalField<String>(j, 'title'),
        airDate = optionalDateField(j, 'airDate'),
        runtime = optionalField<int>(j, 'runtime'),
        watched = optionalField<bool>(j, 'watched') ?? false,
        watchedAt = optionalDateField(j, 'watchedAt');

  final int id;
  final int seriesId;
  final int seasonNumber;
  final int episodeNumber;
  final String? title;
  final DateTime? airDate;
  final int? runtime;
  final bool watched;
  final DateTime? watchedAt;
}
