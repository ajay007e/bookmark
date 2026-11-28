import 'package:flutter/material.dart';

import '../../../data/database/app_database.dart';
import '../common/poster/poster_image.dart';

/// The cover of a list: up to four posters, or an icon when it is empty.
class ListCollage extends StatelessWidget {
  const ListCollage({super.key, required this.items});

  final List<MediaItem> items;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (items.isEmpty) {
      return ColoredBox(
        color: scheme.surfaceContainerHighest,
        child: Center(
          child: Icon(
            Icons.collections_bookmark_outlined,
            size: 36,
            color: scheme.onSurfaceVariant,
          ),
        ),
      );
    }
    if (items.length == 1) return PosterImage.fromItem(items[0]);

    Widget cell(int i) => i < items.length
        ? PosterImage.fromItem(items[i])
        : ColoredBox(color: scheme.surfaceContainerHighest);

    Widget row(int first) => Expanded(
      child: Row(
        children: [
          Expanded(child: cell(first)),
          const SizedBox(width: 2),
          Expanded(child: cell(first + 1)),
        ],
      ),
    );

    return Column(children: [row(0), const SizedBox(height: 2), row(2)]);
  }
}
