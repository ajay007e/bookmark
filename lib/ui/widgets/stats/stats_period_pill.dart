import 'package:flutter/material.dart';

import '../../../models/stats/stats_period.dart';

/// The small button on the stats card that shows the chosen period.
class StatsPeriodPill extends StatelessWidget {
  const StatsPeriodPill({super.key, required this.period, required this.onTap});

  final StatsPeriod period;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final on = scheme.onPrimaryContainer;

    return Material(
      color: on.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 6, 6, 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                period.label,
                style: text.labelLarge?.copyWith(
                  color: on,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 2),
              Icon(Icons.expand_more_rounded, size: 20, color: on),
            ],
          ),
        ),
      ),
    );
  }
}
