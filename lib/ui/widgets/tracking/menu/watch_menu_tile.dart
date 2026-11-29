import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import '../../../../models/watch/menu_entry.dart';
import '../../../../models/watch/watch_action.dart';
import 'watch_action_icon.dart';
import 'watch_action_text.dart';

/// One action in the item menu. A disabled entry is greyed out.
class WatchMenuTile extends StatelessWidget {
  const WatchMenuTile({
    super.key,
    required this.item,
    required this.entry,
    required this.onTap,
  });

  final MediaItem item;
  final MenuEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final subtitle = entry.note ?? actionHint(item, entry.action);
    // "Remove" is shown in the error colour.
    final danger = entry.action == WatchAction.remove && entry.enabled;

    return ListTile(
      enabled: entry.enabled,
      leading: Icon(
        actionIcon(entry.action),
        color: danger ? scheme.error : null,
      ),
      title: Text(
        actionLabel(item, entry.action),
        style: danger ? TextStyle(color: scheme.error) : null,
      ),
      subtitle: subtitle == null ? null : Text(subtitle),
      onTap: entry.enabled ? onTap : null,
    );
  }
}
