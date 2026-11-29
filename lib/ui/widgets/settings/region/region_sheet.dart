import 'package:flutter/material.dart';

import 'region_list.dart';

/// A bottom sheet with a scrollable list of countries. Gives the code of the
/// tapped country, or null when it is dismissed.
Future<String?> askRegion(BuildContext context, {required String current}) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) {
      final scheme = Theme.of(sheetContext).colorScheme;
      final text = Theme.of(sheetContext).textTheme;
      return DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.92,
        builder: (_, scrollController) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 4),
              child: Text('Streaming region', style: text.titleLarge),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                'Sets where "Watch now" looks, and which age rating and release date are shown first.',
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ),
            Expanded(
              child: RegionList(
                controller: scrollController,
                current: current,
                onPick: (code) => Navigator.of(sheetContext).pop(code),
              ),
            ),
          ],
        ),
      );
    },
  );
}
