import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../providers/lists/list_providers.dart';
import '../../actions/list_actions.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/poster/poster_grid.dart';
import '../../widgets/lists/list_menu_button.dart';

/// One custom list: its items in a grid. Long-press an item to remove it.
class ListDetailPage extends ConsumerWidget {
  const ListDetailPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(listProvider(id)).maybeWhen<UserList?>(
      data: (l) => l,
      orElse: () => null,
    );
    final items = ref.watch(listItemsProvider(id));

    // null happens for a moment after the list is deleted
    if (list == null) return const Scaffold();

    return Scaffold(
      appBar: AppBar(
        title: Text(list.name),
        actions: [
          ListMenuButton(
            onRename: () => renameListFlow(context, ref, list),
            onDelete: () => deleteListFlow(context, ref, list),
          ),
        ],
      ),
      body: items.when(
        data: (all) {
          if (all.isEmpty) {
            return const EmptyState(
              compact: true,
              title: 'This list is empty',
              message:
                  'Open a movie, series or book, press and hold its tick button, '
                  'and choose "Add to list".',
            );
          }
          return PosterGrid(
            items: all,
            bottomPadding: 24 + MediaQuery.paddingOf(context).bottom,
            onLongPress: (item) =>
                removeFromListFlow(context, ref, listId: id, item: item),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Something went wrong: $e')),
      ),
    );
  }
}
