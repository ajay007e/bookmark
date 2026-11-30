import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../providers/library/library_providers.dart';
import '../../actions/search_actions.dart';
import '../../widgets/common/buttons/app_bar_action.dart';
import '../../widgets/common/empty_state.dart';
import '../../widgets/common/navigation/nav_bar_clearance.dart';
import '../../widgets/common/navigation/premium_app_bar.dart';
import '../../widgets/home/hero/hero_section.dart';
import '../../widgets/home/poster_row.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(itemCountProvider);
    final hero = ref.watch(heroProvider);
    final wantMovies = ref.watch(wantMoviesHeroProvider);
    final heroHeight = MediaQuery.sizeOf(context).height * 0.6;

    return Scaffold(
      appBar: PremiumAppBar(
        title: 'Bookmark',
        actions: [
          AppBarAction(
            tooltip: 'Search and add',
            icon: Icons.search_rounded,
            onPressed: () => openSearch(context),
          ),
        ],
      ),
      body: count.maybeWhen(
        data: (n) => n == 0
            ? EmptyState(
                title: 'Your Bookmark is empty',
                message:
                    'Search for a movie, series or book and add it to start tracking what you watch and read.',
                actionLabel: 'Search and add',
                onAction: () => openSearch(context),
              )
            : ListView(
                padding: EdgeInsets.only(bottom: navBarClearance(context)),
                children: [
                  HeroSection(
                    active: hero,
                    wanted: wantMovies,
                    height: heroHeight,
                  ),
                  PosterRow(
                    title: 'Recently watched',
                    items: ref.watch(recentWatchedProvider),
                  ),
                  PosterRow(
                    title: 'Recently read',
                    items: ref.watch(recentReadProvider),
                  ),
                ],
              ),
        orElse: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
