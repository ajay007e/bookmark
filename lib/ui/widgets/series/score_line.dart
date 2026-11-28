import 'package:flutter/material.dart';

import '../detail/score_badge.dart';

/// A small rating ring (when there is a score) followed by a line of details.
class ScoreLine extends StatelessWidget {
  const ScoreLine({
    super.key,
    this.score,
    required this.details,
    this.singleLine = false,
  });

  final double? score; // out of 10
  final String details;
  final bool singleLine;

  @override
  Widget build(BuildContext context) {
    final value = score;

    return Row(
      children: [
        if (value != null) ...[
          ScoreBadge(value: value, outOf: 10, size: 26),
          const SizedBox(width: 6),
        ],
        Flexible(
          child: Text(
            details,
            maxLines: singleLine ? 1 : null,
            overflow: singleLine ? TextOverflow.ellipsis : null,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}
