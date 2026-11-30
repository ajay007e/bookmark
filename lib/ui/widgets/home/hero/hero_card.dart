import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../data/database/app_database.dart';
import '../../../../providers/core/database_provider.dart';
import '../../../../providers/detail/series_providers.dart';
import '../../../../services/series/next_episode.dart';
import '../../../actions/reading/reading_actions.dart';
import '../../../actions/series/series_actions.dart';
import '../../common/poster/poster_image.dart';
import 'book_hero_details.dart';
import 'hero_subtitle.dart';
import 'movie_hero_details.dart';
import 'series_hero_details.dart';

/// One poster of the carousel, with its title and quick actions on top.
class HeroCard extends ConsumerWidget {
  const HeroCard({super.key, required this.item});

  final MediaItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final db = ref.read(databaseProvider);
    final isSeries = item.type == MediaType.series;

    final eps = isSeries
        ? ref
              .watch(episodesProvider(item.id))
              .maybeWhen<List<Episode>>(
                data: (l) => l,
                orElse: () => const <Episode>[],
              )
        : const <Episode>[];
    final now = DateTime.now();

    // The buttons call back here, so the actions use the card itself.
    final details = switch (item.type) {
      MediaType.series => SeriesHeroDetails(
        title: item.title,
        next: nextEpisode(eps, now),
        onWatched: (episode) => tickEpisodes(
          context,
          ref,
          seriesId: item.id,
          all: eps,
          targets: [episode],
        ),
      ),
      MediaType.book => BookHeroDetails(
        item: item,
        onUpdate: () => updateProgressFlow(context, ref, item),
        onRead: () => db.markBookRead(item.id, counted: true),
      ),
      MediaType.movie => MovieHeroDetails(
        title: item.title,
        onWatched: () => db.markDone(item, counted: true),
      ),
    };

    return GestureDetector(
      onTap: () => context.push('/item/${item.id}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            fit: StackFit.expand,
            children: [
              PosterImage.fromItem(item, hd: true),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.center,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.85),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 20,
                right: 20,
                bottom: 24,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      heroSubtitle(item, eps, now),
                      style: text.titleSmall?.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 4),
                    details,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
