/// What an import changed.
class ImportReport {
  int added = 0;
  int merged = 0;
  int overwritten = 0;
  int kept = 0;
  int identical = 0;
  int listsAdded = 0;

  String get summary {
    final parts = <String>[
      if (added > 0) '$added added',
      if (merged > 0) '$merged merged',
      if (overwritten > 0) '$overwritten replaced from the backup',
      if (kept > 0) '$kept kept as on your phone',
      if (identical > 0) '$identical already the same',
      if (listsAdded > 0) '$listsAdded new list${listsAdded == 1 ? '' : 's'}',
    ];
    return parts.isEmpty
        ? 'Nothing to import.'
        : 'Import done: ${parts.join(', ')}.';
  }
}
