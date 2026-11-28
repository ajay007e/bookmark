import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';

IconData _iconFor(MediaType type) => switch (type) {
  MediaType.book => Icons.menu_book,
  MediaType.movie => Icons.movie,
  MediaType.series => Icons.tv,
};

/// Shown when there is no image: an icon, plus the title when there is room.
class PosterPlaceholder extends StatelessWidget {
  const PosterPlaceholder({super.key, required this.type, required this.title});

  final MediaType type;
  final String title;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final icon = Icon(_iconFor(type), color: scheme.onSurfaceVariant);

    return LayoutBuilder(
      builder: (context, constraints) {
        final small = constraints.maxWidth < 80;
        return Container(
          color: scheme.surfaceContainerHighest,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(8),
          child: small
              ? icon
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    icon,
                    const SizedBox(height: 6),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
        );
      },
    );
  }
}
