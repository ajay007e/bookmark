import 'package:flutter/material.dart';

import '../../../data/backup/importing/import_preview.dart';
import 'conflict_list.dart';

/// Asks what to do with titles that differ. Gives null when it is dismissed.
Future<ImportChoice?> askImportChoice(
  BuildContext context,
  ImportPreview preview,
) {
  final n = preview.conflicts.length;
  return showModalBottomSheet<ImportChoice>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) {
      final text = Theme.of(sheetContext).textTheme;
      final scheme = Theme.of(sheetContext).colorScheme;
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                '$n item${n == 1 ? '' : 's'} differ',
                style: text.titleLarge,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 8),
              child: Text(
                'These are on your phone and in the backup, with different progress. '
                'Choose what to do with them. Everything else in the backup is added.',
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
            ConflictList(conflicts: preview.conflicts),
            const Divider(height: 24),
            ListTile(
              leading: const Icon(Icons.merge_type_rounded),
              title: const Text('Merge both (recommended)'),
              subtitle: const Text(
                'Keeps every ticked episode and history row from both sides. '
                'The later activity decides the status.',
              ),
              onTap: () => Navigator.of(sheetContext).pop(ImportChoice.merge),
            ),
            ListTile(
              leading: const Icon(Icons.smartphone_rounded),
              title: const Text("Keep my phone's version"),
              subtitle: const Text('These items stay exactly as they are.'),
              onTap: () =>
                  Navigator.of(sheetContext).pop(ImportChoice.keepPhone),
            ),
            ListTile(
              leading: const Icon(Icons.restore_rounded),
              title: const Text("Use the backup's version"),
              subtitle: const Text(
                'Overwrites progress on these items. Anything ticked after the backup is lost.',
              ),
              onTap: () =>
                  Navigator.of(sheetContext).pop(ImportChoice.useBackup),
            ),
          ],
        ),
      );
    },
  );
}
