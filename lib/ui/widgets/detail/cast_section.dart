import 'package:flutter/material.dart';

import '../../../models/detail/cast_member.dart';
import 'cast_row.dart';
import 'section_divider.dart';

/// A divider, the "Cast" heading and the row of actors.
class CastSection extends StatelessWidget {
  const CastSection({super.key, required this.cast});

  final List<CastMember> cast;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionDivider(),
        Text('Cast', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        CastRow(cast: cast),
      ],
    );
  }
}
