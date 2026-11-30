import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../models/stats/stats_period.dart';
import '../../../providers/stats/stats_provider.dart';
import 'stats_card_content.dart';
import 'stats_period_pill.dart';
import 'stats_period_sheet.dart';

/// Watch time and counts for one period. The pill in the corner opens a
/// sheet to change the period, tapping the card opens the detailed stats
/// for that period.
class StatsCard extends ConsumerStatefulWidget {
  const StatsCard({super.key});

  @override
  ConsumerState<StatsCard> createState() => _StatsCardState();
}

class _StatsCardState extends ConsumerState<StatsCard> {
  StatsPeriod _period = StatsPeriod.week;

  Future<void> _pickPeriod() async {
    final picked = await showStatsPeriodSheet(context, current: _period);
    if (picked != null && mounted) setState(() => _period = picked);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final stats = ref.watch(statsProvider(_period));

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => context.push('/stats?period=${_period.name}'),
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 190),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [scheme.primaryContainer, scheme.tertiaryContainer],
                ),
              ),
              child: stats.when(
                data: (s) => StatsCardContent(period: _period, stats: s),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) =>
                    Center(child: Text('Something went wrong: $e')),
              ),
            ),
            Positioned(
              top: 14,
              right: 14,
              child: StatsPeriodPill(period: _period, onTap: _pickPeriod),
            ),
          ],
        ),
      ),
    );
  }
}
