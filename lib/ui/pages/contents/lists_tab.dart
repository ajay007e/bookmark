import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/genre/genre_providers.dart';
import '../../../providers/lists/list_providers.dart';
import '../../actions/genre_actions.dart';
import '../../actions/list_actions.dart';
import '../../widgets/common/navigation/nav_bar_clearance.dart';
import '../../widgets/genre/genre_overview.dart';
import '../../widgets/lists/list_grid.dart';
import '../../widgets/lists/list_section_heading.dart';

/// The Lists segment: browse by genre, then your own lists.
class ListsTab extends ConsumerWidget {
  const ListsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final genres = ref.watch(genreCountsProvider);
    final lists = ref.watch(listsProvider);

    return ListView(
      padding: EdgeInsets.fromLTRB(0, 8, 0, navBarClearance(context)),
      children: [
        const ListSectionHeading('Browse by genre'),
        const SizedBox(height: 12),
        genres.when(
          data: (list) => GenreOverview(
            genres: list,
            onSelected: (name) => openGenre(context, name),
            onShowAll: () => browseAllGenres(context, list),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text('Something went wrong: $e'),
          ),
        ),
        const SizedBox(height: 28),
        const ListSectionHeading('My lists'),
        const SizedBox(height: 12),
        lists.when(
          data: (all) => ListGrid(
            lists: all,
            onNew: () => createListFlow(context, ref),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text('Something went wrong: $e'),
          ),
        ),
      ],
    );
  }
}
