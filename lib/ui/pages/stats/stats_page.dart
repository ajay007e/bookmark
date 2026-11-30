import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/stats/stats_filter.dart';
import '../../../models/stats/stats_period.dart';
import '../../../providers/library/library_providers.dart';
import '../../../providers/stats/stats_provider.dart';
import '../../widgets/common/pill_segments.dart';
import '../../widgets/stats/detail/stats_body.dart';
import '../../widgets/stats/detail/stats_period_chips.dart';

class StatsPage extends ConsumerStatefulWidget {
  const StatsPage({super.key, this.initialPeriod = StatsPeriod.month});

  final StatsPeriod initialPeriod;

  @override
  ConsumerState<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends ConsumerState<StatsPage> {
  late StatsPeriod _period = widget.initialPeriod;
  StatsFilter _filter = StatsFilter.all;

  @override
  Widget build(BuildContext context) {
    final summary = ref.watch(
      detailStatsProvider((period: _period, filter: _filter)),
    );

    final dropped = ref
        .watch(itemsByTypeProvider(MediaType.book))
        .maybeWhen<int>(
          data: (l) => l.where((i) => i.status == Status.dropped).length,
          orElse: () => 0,
        );

    return Scaffold(
      appBar: AppBar(title: const Text('Stats')),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          0,
          8,
          0,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          PillSegments(
            labels: [for (final f in StatsFilter.values) f.label],
            selected: _filter.index,
            onChanged: (i) => setState(() => _filter = StatsFilter.values[i]),
          ),
          const SizedBox(height: 12),
          StatsPeriodChips(
            selected: _period,
            onSelected: (p) => setState(() => _period = p),
          ),
          const SizedBox(height: 16),
          summary.when(
            data: (s) => StatsBody(
              summary: s,
              filter: _filter,
              period: _period,
              dropped: dropped,
            ),
            loading: () => const Padding(
              padding: EdgeInsets.all(48),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Something went wrong: $e'),
            ),
          ),
        ],
      ),
    );
  }
}
