import '../../../data/backup/importing/import_preview.dart';

/// The question asked before importing a backup that has no conflicts.
String importMessage(ImportPreview preview) {
  final n = preview.newItems.length;
  final lists = preview.file.lists.length;

  if (preview.libraryEmpty) {
    return 'Import $n item${n == 1 ? '' : 's'} and $lists '
        'list${lists == 1 ? '' : 's'} from this backup?';
  }
  return '$n new item${n == 1 ? '' : 's'} will be added. '
      '${preview.identical} already on your phone will be skipped. '
      'Nothing on your phone is changed.';
}
