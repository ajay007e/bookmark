import 'package:flutter/material.dart';

/// A sheet that names the data sources.
void showCreditsSheet(BuildContext context) {
  final text = Theme.of(context).textTheme;
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (_) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Credits and data sources', style: text.titleLarge),
            const SizedBox(height: 16),
            Text(
              'Movie and series data: this product uses the TMDB API but is not '
              'endorsed or certified by TMDB.',
              style: text.bodyMedium,
            ),
            const SizedBox(height: 12),
            Text(
              'Streaming data by JustWatch, via TMDB.',
              style: text.bodyMedium,
            ),
            const SizedBox(height: 12),
            Text('Book data: Open Library.', style: text.bodyMedium),
          ],
        ),
      ),
    ),
  );
}
