import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/app_database.dart';
import 'empty_hero.dart';
import 'hero_carousel.dart';

/// The top of the Home page: what is in progress, then wish list movies.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.active,
    required this.wanted,
    required this.height,
  });

  final AsyncValue<List<MediaItem>> active;
  final AsyncValue<List<MediaItem>> wanted;
  final double height;

  @override
  Widget build(BuildContext context) {
    return active.when(
      data: (list) {
        final extra = wanted.maybeWhen<List<MediaItem>>(
          data: (l) => l,
          orElse: () => const <MediaItem>[],
        );
        final items = [...list, ...extra];
        return items.isEmpty
            ? const EmptyHero()
            : HeroCarousel(items: items, height: height);
      },
      loading: () => SizedBox(
        height: height,
        child: const Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Something went wrong: $e'),
      ),
    );
  }
}
