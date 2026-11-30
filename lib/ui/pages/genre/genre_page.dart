import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/labels.dart';
import '../../../providers/genre/genre_providers.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/filter_chip_row.dart';
import '../../widgets/common/poster/poster_grid.dart';

/// Everything in the library with one genre, across movies, series and books.
class GenrePage extends ConsumerStatefulWidget {
  const GenrePage({super.key, required this.genre});

  final String genre;

  @override
  ConsumerState<GenrePage> createState() => _GenrePageState();
}

class _GenrePageState extends ConsumerState<GenrePage> {
  MediaType? _type; // null = all

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(itemsByGenreProvider(widget.genre));

    return Scaffold(
      appBar: AppBar(title: Text(widget.genre)),
      body: items.when(
        data: (list) {
          if (list.isEmpty) {
            return const EmptyState(
              compact: true,
              title: 'Nothing here',
              message: 'No item in your library has this genre.',
            );
          }

          // Only offer type filters that have something in them.
          final types = MediaType.values
              .where((t) => list.any((i) => i.type == t))
              .toList();
          final active = types.contains(_type) ? _type : null;
          final shown = active == null
              ? list
              : list.where((i) => i.type == active).toList();

          return Column(
            children: [
              if (types.length > 1)
                FilterChipRow<MediaType>(
                  values: types,
                  selected: active,
                  labelOf: typeLabel,
                  onSelected: (t) => setState(() => _type = t),
                ),
              Expanded(
                child: PosterGrid(
                  items: shown,
                  bottomPadding: 24 + MediaQuery.paddingOf(context).bottom,
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Something went wrong: $e')),
      ),
    );
  }
}
