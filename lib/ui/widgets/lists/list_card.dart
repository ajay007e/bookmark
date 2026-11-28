import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/count_labels.dart';
import '../../../data/database/app_database.dart';
import '../../../providers/lists/list_providers.dart';
import 'list_collage.dart';

/// A list as a card: poster collage, name and item count.
class ListCard extends ConsumerWidget {
  const ListCard({super.key, required this.list, required this.count});

  final UserList list;
  final int count;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final items = ref
        .watch(listItemsProvider(list.id))
        .maybeWhen<List<MediaItem>>(data: (l) => l, orElse: () => const []);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => context.push('/list/${list.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: ListCollage(items: items.take(4).toList()),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            list.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(itemCountLabel(count), style: text.bodySmall),
        ],
      ),
    );
  }
}
