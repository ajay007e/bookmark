import 'package:flutter/material.dart';

import '../../common/rounded_progress_bar.dart';

/// "Episodes 10", how many are watched, and a progress bar.
class SeasonProgressHeader extends StatelessWidget {
  const SeasonProgressHeader({
    super.key,
    required this.total,
    required this.watched,
  });

  final int total;
  final int watched;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text('Episodes $total', style: text.titleMedium),
            ),
            if (total > 0) Text('$watched/$total', style: text.titleSmall),
          ],
        ),
        if (total > 0) ...[
          const SizedBox(height: 8),
          RoundedProgressBar(height: 8, value: watched / total),
        ],
      ],
    );
  }
}
