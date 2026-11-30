import 'package:flutter/material.dart';

import '../../../data/database/app_database.dart';

/// Movies, Series or Books.
class MediaTypeSelector extends StatelessWidget {
  const MediaTypeSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final MediaType selected;
  final ValueChanged<MediaType> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<MediaType>(
      showSelectedIcon: false,
      segments: const [
        ButtonSegment(
          value: MediaType.movie,
          icon: Icon(Icons.movie_outlined),
          label: Text('Movies'),
        ),
        ButtonSegment(
          value: MediaType.series,
          icon: Icon(Icons.tv_outlined),
          label: Text('Series'),
        ),
        ButtonSegment(
          value: MediaType.book,
          icon: Icon(Icons.menu_book_outlined),
          label: Text('Books'),
        ),
      ],
      selected: {selected},
      onSelectionChanged: (s) => onChanged(s.first),
    );
  }
}
