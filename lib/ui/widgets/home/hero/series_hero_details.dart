import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import 'hero_tick_button.dart';
import 'hero_title.dart';

/// Series title, and the next episode with its tick.
class SeriesHeroDetails extends StatelessWidget {
  const SeriesHeroDetails({
    super.key,
    required this.title,
    required this.next,
    required this.onWatched,
  });

  final String title;
  final Episode? next; // null when you are all caught up
  final ValueChanged<Episode> onWatched;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final n = next;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeroTitle(title),
        if (n != null) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  'S${n.seasonNumber} E${n.episodeNumber} · ${n.title ?? 'Episode ${n.episodeNumber}'}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleMedium?.copyWith(color: Colors.white),
                ),
              ),
              const SizedBox(width: 12),
              HeroTickButton(
                tooltip: 'Mark as watched',
                onPressed: () => onWatched(n),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
