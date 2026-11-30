import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/regions.dart';
import '../../../../models/detail/watch_options.dart';
import '../../../../providers/settings/region_provider.dart';
import '../../../actions/link_actions.dart';
import 'watch_provider_group.dart';

/// "Watch now": where it can be streamed, rented or bought in the chosen region.
/// Pass null while the details are still loading.
class WatchNowSection extends ConsumerWidget {
  const WatchNowSection({super.key, required this.options});

  final WatchOptions? options;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final o = options;
    if (o == null) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final country = regionName(
      ref.watch(regionProvider).asData?.value ?? defaultRegion,
    );
    void open() => openLink(context, o.link);

    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Watch now', style: text.titleMedium),
          const SizedBox(height: 8),
          if (o.isEmpty)
            Text(
              'Not on any streaming service in $country right now.',
              style: text.bodyMedium,
            )
          else ...[
            WatchProviderGroup(
              label: 'Stream',
              providers: o.stream,
              onTap: open,
            ),
            WatchProviderGroup(label: 'Free', providers: o.free, onTap: open),
            WatchProviderGroup(label: 'Rent', providers: o.rent, onTap: open),
            WatchProviderGroup(label: 'Buy', providers: o.buy, onTap: open),
            const SizedBox(height: 4),
            Text(
              'Streaming data by JustWatch, via TMDB.',
              style: text.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ],
      ),
    );
  }
}
