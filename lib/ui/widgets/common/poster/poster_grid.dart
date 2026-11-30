import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import 'poster_card.dart';

/// Library items as posters, three in a row.
class PosterGrid extends StatelessWidget {
  const PosterGrid({
    super.key,
    required this.items,
    required this.bottomPadding,
    this.onLongPress,
  });

  final List<MediaItem> items;
  final double bottomPadding;
  final ValueChanged<MediaItem>? onLongPress;

  @override
  Widget build(BuildContext context) {
    final longPress = onLongPress;

    return GridView.builder(
      padding: EdgeInsets.fromLTRB(12, 12, 12, bottomPadding),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.55,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final card = PosterCard(item: items[i]);
        if (longPress == null) return card;
        return GestureDetector(
          onLongPress: () => longPress(items[i]),
          child: card,
        );
      },
    );
  }
}
