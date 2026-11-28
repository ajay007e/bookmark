import 'package:flutter/material.dart';

import '../../../../core/clock_labels.dart';

/// A ring that empties as the time to answer runs out.
class CountdownRing extends StatelessWidget {
  const CountdownRing({
    super.key,
    required this.secondsLeft,
    required this.total,
  });

  final int secondsLeft;
  final Duration total;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final fraction = total.inSeconds == 0
        ? 0.0
        : (secondsLeft / total.inSeconds).clamp(0.0, 1.0);

    return SizedBox(
      width: 120,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CircularProgressIndicator(
              value: fraction,
              strokeWidth: 8,
              color: scheme.error,
              backgroundColor: scheme.onErrorContainer.withValues(alpha: 0.15),
            ),
          ),
          Text(
            countdownLabel(secondsLeft),
            style: text.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: scheme.onErrorContainer,
            ),
          ),
        ],
      ),
    );
  }
}
