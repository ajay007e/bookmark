import 'package:flutter/material.dart';

import '../../../models/genre_count.dart';

/// The most common genres as a sideways row of chips, with a chip for the
/// rest. Shows a hint while there are no genres.
class GenreOverview extends StatelessWidget {
  const GenreOverview({
    super.key,
    required this.genres,
    required this.onSelected,
    required this.onShowAll,
  });

  /// How many of the most common genres show in the row.
  static const _topCount = 8;

  final List<GenreCount> genres;
  final ValueChanged<String> onSelected;
  final VoidCallback onShowAll;

  @override
  Widget build(BuildContext context) {
    if (genres.isEmpty) {
      final text = Theme.of(context).textTheme;
      final scheme = Theme.of(context).colorScheme;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          'Genres appear here once you add movies, series or books.',
          style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
      );
    }

    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          for (final g in genres.take(_topCount))
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ActionChip(
                label: Text('${g.name} · ${g.count}'),
                onPressed: () => onSelected(g.name),
              ),
            ),
          if (genres.length > _topCount)
            ActionChip(
              avatar: const Icon(Icons.expand_more_rounded, size: 18),
              label: Text('All genres (${genres.length})'),
              onPressed: onShowAll,
            ),
        ],
      ),
    );
  }
}
