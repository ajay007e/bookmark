import 'package:flutter/material.dart';

import '../../common/rounded_progress_bar.dart';
import 'stats_section_card.dart';

/// The most common genres, each with a bar relative to the first.
class TopGenresCard extends StatelessWidget {
  const TopGenresCard({super.key, required this.genres});

  /// Most common first. Must not be empty.
  final List<({String name, int titles})> genres;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return StatsSectionCard(
      title: 'Top genres',
      subtitle: 'Number of different titles',
      child: Column(
        children: [
          for (final g in genres)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          g.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: text.bodyMedium,
                        ),
                      ),
                      Text('${g.titles}', style: text.labelLarge),
                    ],
                  ),
                  const SizedBox(height: 4),
                  RoundedProgressBar(
                    height: 8,
                    value: g.titles / genres.first.titles,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
