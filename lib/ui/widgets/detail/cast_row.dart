import 'package:flutter/material.dart';

import '../../../models/detail/cast_member.dart';
import '../common/horizontal_scroll_row.dart';
import 'cast_tile.dart';

/// Horizontal list of round cast photos with name and character.
class CastRow extends StatelessWidget {
  const CastRow({super.key, required this.cast});

  final List<CastMember> cast;

  @override
  Widget build(BuildContext context) {
    return HorizontalScrollRow(
      children: [for (final member in cast) CastTile(member: member)],
    );
  }
}
