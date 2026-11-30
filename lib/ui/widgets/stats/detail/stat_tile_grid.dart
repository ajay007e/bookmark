import 'package:flutter/material.dart';

import '../../../../models/stats/stat_tile_data.dart';
import 'stat_tile.dart';

/// The small number cards, two in a row.
class StatTileGrid extends StatelessWidget {
  const StatTileGrid({super.key, required this.tiles});

  final List<StatTileData> tiles;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.6,
      children: [for (final t in tiles) StatTile(data: t)],
    );
  }
}
