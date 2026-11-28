import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../providers/core/database_provider.dart';
import '../../actions/list_actions.dart';
import 'list_membership_list.dart';

/// A sheet with a checkbox for every list. Ticking adds the item at once.
Future<void> showAddToListSheet(BuildContext context, MediaItem item) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => _AddToListSheet(item: item),
  );
}

class _AddToListSheet extends ConsumerWidget {
  const _AddToListSheet({required this.item});

  final MediaItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.read(databaseProvider);
    final text = Theme.of(context).textTheme;

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text('Add to list', style: text.titleLarge),
            ),
            ListTile(
              leading: const Icon(Icons.add_rounded),
              title: const Text('New list'),
              onTap: () async {
                final id = await createListFlow(context, ref);
                if (id != null) await db.setInList(id, item.id, true);
              },
            ),
            const Divider(height: 1),
            Flexible(child: ListMembershipList(item: item)),
          ],
        ),
      ),
    );
  }
}
