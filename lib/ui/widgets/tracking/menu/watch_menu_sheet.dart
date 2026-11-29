import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import '../../../../models/watch/menu_entry.dart';
import '../../../../models/watch/watch_action.dart';
import 'watch_menu_header.dart';
import 'watch_menu_tile.dart';

/// The menu of a movie, series or book. Gives the picked action, or null.
Future<WatchAction?> showWatchMenuSheet(
  BuildContext context,
  MediaItem item,
  List<MenuEntry> entries,
) {
  return showModalBottomSheet<WatchAction>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WatchMenuHeader(item: item),
          for (final e in entries)
            WatchMenuTile(
              item: item,
              entry: e,
              onTap: () => Navigator.of(sheetContext).pop(e.action),
            ),
        ],
      ),
    ),
  );
}
