import 'package:flutter/material.dart';

import '../../../models/search_result.dart';
import '../common/poster/poster_image.dart';

/// One result: poster, title, details, and "Added" when it is in the library.
class SearchResultTile extends StatelessWidget {
  const SearchResultTile({
    super.key,
    required this.result,
    required this.added,
    required this.onTap,
  });

  final SearchResult result;
  final bool added;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final r = result;

    return ListTile(
      leading: SizedBox(
        width: 48,
        height: 72,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: PosterImage(type: r.type, title: r.title, url: r.posterUrl),
        ),
      ),
      title: Text(r.title, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: r.subtitle.isEmpty
          ? null
          : Text(r.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: added
          ? const Chip(
              label: Text('Added'),
              visualDensity: VisualDensity.compact,
            )
          : const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
