import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/labels.dart';
import '../../../providers/library/library_providers.dart';
import '../../actions/search_actions.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/filter_chip_row.dart';
import '../../widgets/common/navigation/nav_bar_clearance.dart';
import '../../widgets/common/poster/poster_grid.dart';

/// All books, movies or series with a status filter.
/// It is a segment body inside the Contents tab, so it has no Scaffold.
class MediaListTab extends ConsumerStatefulWidget {
  const MediaListTab({super.key, required this.type});

  final MediaType type;

  @override
  ConsumerState<MediaListTab> createState() => _MediaListTabState();
}

class _MediaListTabState extends ConsumerState<MediaListTab>
    with AutomaticKeepAliveClientMixin {
  Status? _filter;

  @override
  bool get wantKeepAlive => true; // keep filter and scroll when swiping away

  @override
  Widget build(BuildContext context) {
    super.build(context); // required by AutomaticKeepAliveClientMixin

    final items = ref.watch(itemsByTypeProvider(widget.type));
    final statuses = widget.type == MediaType.book
        ? Status.values
        : Status.values.where((s) => s != Status.dropped).toList();
    final name = typeLabel(widget.type).toLowerCase();

    return items.when(
      data: (list) {
        if (list.isEmpty) {
          return EmptyState(
            title: 'No $name yet',
            message: 'Search for one and add it to start tracking.',
            actionLabel: 'Search $name',
            onAction: () => openSearch(context, type: widget.type),
          );
        }

        final shown = _filter == null
            ? list
            : list.where((i) => i.status == _filter).toList();

        return Column(
          children: [
            FilterChipRow<Status>(
              values: statuses,
              selected: _filter,
              labelOf: (s) => statusLabel(widget.type, s),
              onSelected: (s) => setState(() => _filter = s),
            ),
            Expanded(
              child: shown.isEmpty
                  ? const Center(child: Text('Nothing here with this status'))
                  : PosterGrid(
                      items: shown,
                      bottomPadding: navBarClearance(context),
                    ),
            ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Something went wrong: $e')),
    );
  }
}
