import 'package:flutter/material.dart';

import '../../../../models/stats/stats_summary.dart';

/// Simple bars, with the highest one in the full accent colour.
class ActivityBarChart extends StatelessWidget {
  const ActivityBarChart({super.key, required this.bars});

  final List<StatBar> bars;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final maxValue = bars.fold<int>(0, (m, b) => b.value > m ? b.value : m);
    final gap = bars.length > 20 ? 1.0 : 3.0;

    double factor(int v) {
      if (maxValue == 0 || v == 0) return 0.02;
      return (v / maxValue).clamp(0.05, 1.0).toDouble();
    }

    return SizedBox(
      height: 150,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final b in bars)
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: gap),
                child: Column(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: FractionallySizedBox(
                          heightFactor: factor(b.value),
                          widthFactor: 1,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: (maxValue > 0 && b.value == maxValue)
                                  ? scheme.primary
                                  : scheme.primary.withValues(alpha: 0.35),
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(4),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: 14,
                      child: Center(
                        child: Text(
                          b.label,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.visible,
                          style: Theme.of(
                            context,
                          ).textTheme.labelSmall?.copyWith(fontSize: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
