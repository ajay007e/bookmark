import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/search_result.dart';
import '../../../providers/library/library_providers.dart';
import '../common/horizontal_scroll_row.dart';
import 'similar_tile.dart';

/// "You may also like". Tap any item to open its page. Items already in your
/// library open the saved page and show a small tick.
class SimilarRow extends ConsumerWidget {
  const SimilarRow({super.key, required this.type, required this.items});

  final MediaType type;
  final List<SearchResult> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (items.isEmpty) return const SizedBox.shrink();

    // external id -> database id, for the items already in the library
    final owned = ref
        .watch(itemsByTypeProvider(type))
        .maybeWhen<Map<String, int>>(
          data: (list) => {for (final i in list) i.externalId: i.id},
          orElse: () => const <String, int>{},
        );
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Text('You may also like', style: text.titleMedium),
        const SizedBox(height: 8),
        HorizontalScrollRow(
          children: [
            for (final r in items)
              SimilarTile(result: r, libraryId: owned[r.externalId]),
          ],
        ),
      ],
    );
  }
}
