import 'package:flutter/material.dart';

import '../../../models/search_result.dart';
import 'search_result_tile.dart';

/// The search results, one per row.
class SearchResultsList extends StatelessWidget {
  const SearchResultsList({
    super.key,
    required this.results,
    required this.owned,
    required this.onOpen,
  });

  final List<SearchResult> results;

  /// External id -> database id, for the items already in the library.
  final Map<String, int> owned;

  final void Function(SearchResult result, int? ownedId) onOpen;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: results.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (_, i) {
        final r = results[i];
        final ownedId = owned[r.externalId];
        return SearchResultTile(
          result: r,
          added: ownedId != null,
          onTap: () => onOpen(r, ownedId),
        );
      },
    );
  }
}
