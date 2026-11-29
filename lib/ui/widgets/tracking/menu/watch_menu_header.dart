import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import '../../../../models/labels.dart';
import '../../../../providers/draft/draft_item.dart';

/// The title and status at the top of the item menu.
class WatchMenuHeader extends StatelessWidget {
  const WatchMenuHeader({super.key, required this.item});

  final MediaItem item;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.titleMedium,
          ),
          Text(
            item.isDraft
                ? 'Not in your library yet'
                : 'Status: ${statusLabel(item.type, item.status)}',
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
