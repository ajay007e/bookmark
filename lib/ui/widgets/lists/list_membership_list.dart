import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/count_labels.dart';
import '../../../data/database/app_database.dart';
import '../../../providers/core/database_provider.dart';
import '../../../providers/lists/list_providers.dart';

/// Every list with a checkbox. Ticking one adds [item] to it at once.
class ListMembershipList extends ConsumerWidget {
  const ListMembershipList({super.key, required this.item});

  final MediaItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.read(databaseProvider);
    final lists = ref.watch(listsProvider);
    final member = ref
        .watch(itemListIdsProvider(item.id))
        .maybeWhen<Set<int>>(data: (s) => s, orElse: () => const <int>{});

    return lists.when(
      data: (all) {
        if (all.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Text('You have no lists yet. Create one above.'),
          );
        }
        return ListView(
          shrinkWrap: true,
          children: [
            for (final e in all)
              CheckboxListTile(
                value: member.contains(e.list.id),
                title: Text(e.list.name),
                subtitle: Text(itemCountLabel(e.count)),
                onChanged: (v) =>
                    db.setInList(e.list.id, item.id, v ?? false),
              ),
          ],
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Padding(
        padding: const EdgeInsets.all(24),
        child: Text('Something went wrong: $e'),
      ),
    );
  }
}
