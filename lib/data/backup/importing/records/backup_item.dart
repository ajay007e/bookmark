import '../../../../models/enums.dart';
import '../json_fields.dart';

/// A movie, series or book as saved in a backup.
class BackupItem {
  BackupItem(Map<String, dynamic> j)
      : id = requireField<int>(j, 'id'),
        type = enumByName(MediaType.values, requireField<String>(j, 'type')),
        externalId = requireField<String>(j, 'externalId'),
        title = requireField<String>(j, 'title'),
        posterUrl = optionalField<String>(j, 'posterUrl'),
        overview = optionalField<String>(j, 'overview'),
        year = optionalField<int>(j, 'year'),
        genres = optionalField<String>(j, 'genres') ?? '',
        status = enumByName(Status.values, requireField<String>(j, 'status')),
        rating = optionalField<int>(j, 'rating'),
        runtime = optionalField<int>(j, 'runtime'),
        ongoing = optionalField<bool>(j, 'ongoing'),
        author = optionalField<String>(j, 'author'),
        pageCount = optionalField<int>(j, 'pageCount'),
        currentPage = optionalField<int>(j, 'currentPage') ?? 0,
        progressUnit = optionalEnumField(ProgressUnit.values, j, 'progressUnit'),
        dropReason = optionalField<String>(j, 'dropReason'),
        droppedAtPage = optionalField<int>(j, 'droppedAtPage'),
        addedAt = optionalDateField(j, 'addedAt') ?? DateTime.now(),
        lastActivityAt = optionalDateField(j, 'lastActivityAt') ?? DateTime.now();

  final int id;
  final MediaType type;
  final String externalId;
  final String title;
  final String? posterUrl;
  final String? overview;
  final int? year;
  final String genres;
  final Status status;
  final int? rating;
  final int? runtime;
  final bool? ongoing;
  final String? author;
  final int? pageCount;
  final int currentPage;
  final ProgressUnit? progressUnit;
  final String? dropReason;
  final int? droppedAtPage;
  final DateTime addedAt;
  final DateTime lastActivityAt;
}
