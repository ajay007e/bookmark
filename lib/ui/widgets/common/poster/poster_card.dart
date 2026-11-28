import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../data/database/app_database.dart';
import 'poster_image.dart';
import 'poster_tile.dart';

/// A library item as a poster with its title. Tap to open its page.
class PosterCard extends StatelessWidget {
  const PosterCard({super.key, required this.item, this.width});

  final MediaItem item;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final card = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => context.push('/item/${item.id}'),
      child: PosterTile(title: item.title, poster: PosterImage.fromItem(item)),
    );
    return width == null ? card : SizedBox(width: width, child: card);
  }
}
