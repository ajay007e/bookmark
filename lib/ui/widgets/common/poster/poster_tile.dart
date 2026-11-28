import 'package:flutter/material.dart';

/// A rounded 2:3 poster with a one-line title under it.
class PosterTile extends StatelessWidget {
  const PosterTile({
    super.key,
    required this.title,
    required this.poster,
    this.mainAxisSize = MainAxisSize.max,
  });

  final String title;
  final Widget poster;
  final MainAxisSize mainAxisSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: mainAxisSize,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 2 / 3,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: poster,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ),
      ],
    );
  }
}
