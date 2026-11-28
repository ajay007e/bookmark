import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// The wide image of an episode, with a placeholder when there is none.
class EpisodeStill extends StatelessWidget {
  const EpisodeStill({super.key, this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final still = url;

    final placeholder = ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Icon(Icons.tv, color: scheme.onSurfaceVariant),
    );

    return SizedBox(
      width: 120,
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: still == null
              ? placeholder
              : CachedNetworkImage(
                  imageUrl: still,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => placeholder,
                  errorWidget: (_, _, _) => placeholder,
                ),
        ),
      ),
    );
  }
}
