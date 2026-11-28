import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../models/search_result.dart';
import '../common/poster/poster_image.dart';
import '../common/poster/poster_tile.dart';
import 'in_library_badge.dart';

/// One suggestion in "You may also like".
class SimilarTile extends StatelessWidget {
  const SimilarTile({super.key, required this.result, this.libraryId});

  final SearchResult result;

  /// The database id, when the item is already in the library.
  final int? libraryId;

  void _open(BuildContext context) {
    if (libraryId != null) {
      context.push('/item/$libraryId');
    } else {
      context.push('/preview', extra: result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _open(context),
      child: SizedBox(
        width: 110,
        child: PosterTile(
          mainAxisSize: MainAxisSize.min,
          title: result.title,
          poster: Stack(
            fit: StackFit.expand,
            children: [
              PosterImage(
                type: result.type,
                title: result.title,
                url: result.posterUrl,
              ),
              if (libraryId != null)
                const Positioned(top: 6, right: 6, child: InLibraryBadge()),
            ],
          ),
        ),
      ),
    );
  }
}
