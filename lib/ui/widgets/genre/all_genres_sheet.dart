import 'package:flutter/material.dart';

import '../../../models/genre_count.dart';

/// A scrollable sheet of every genre. Gives the name of the tapped one, or
/// null when it is dismissed.
Future<String?> askGenre(BuildContext context, List<GenreCount> genres) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.35,
      maxChildSize: 0.92,
      builder: (_, scrollController) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: Text(
              'All genres',
              style: Theme.of(sheetContext).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: genres.length,
              itemBuilder: (_, i) {
                final g = genres[i];
                return ListTile(
                  title: Text(g.name),
                  trailing: Text(
                    '${g.count}',
                    style: Theme.of(sheetContext).textTheme.labelLarge,
                  ),
                  onTap: () => Navigator.of(sheetContext).pop(g.name),
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
