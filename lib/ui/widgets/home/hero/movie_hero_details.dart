import 'package:flutter/material.dart';

import 'hero_tick_button.dart';
import 'hero_title.dart';

/// Movie title with its tick.
class MovieHeroDetails extends StatelessWidget {
  const MovieHeroDetails({
    super.key,
    required this.title,
    required this.onWatched,
  });

  final String title;
  final VoidCallback onWatched;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: HeroTitle(title)),
        const SizedBox(width: 12),
        HeroTickButton(tooltip: 'Mark as watched', onPressed: onWatched),
      ],
    );
  }
}
