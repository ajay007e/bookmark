import 'package:flutter/material.dart';

import '../../../../core/format.dart';
import 'legend_dot.dart';

/// One bar split between movie and series watch time.
class WatchSplitBar extends StatelessWidget {
  const WatchSplitBar({
    super.key,
    required this.movieMinutes,
    required this.seriesMinutes,
  });

  final int movieMinutes;
  final int seriesMinutes;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final total = movieMinutes + seriesMinutes;
    final moviePct = (movieMinutes * 100 / total).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            height: 16,
            child: Row(
              children: [
                if (movieMinutes > 0)
                  Expanded(
                    flex: movieMinutes,
                    child: ColoredBox(color: scheme.primary),
                  ),
                if (seriesMinutes > 0)
                  Expanded(
                    flex: seriesMinutes,
                    child: ColoredBox(color: scheme.tertiary),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            LegendDot(color: scheme.primary),
            const SizedBox(width: 6),
            Text(
              'Movies ${formatMinutes(movieMinutes)} · $moviePct%',
              style: text.bodySmall,
            ),
            const Spacer(),
            LegendDot(color: scheme.tertiary),
            const SizedBox(width: 6),
            Text(
              'Series ${formatMinutes(seriesMinutes)} · ${100 - moviePct}%',
              style: text.bodySmall,
            ),
          ],
        ),
      ],
    );
  }
}
