import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/image_urls.dart';
import '../../../../data/database/app_database.dart';
import 'poster_placeholder.dart';

/// Poster or cover image, with a simple placeholder when there is no image.
class PosterImage extends StatelessWidget {
  const PosterImage({
    super.key,
    required this.type,
    required this.title,
    this.url,
    this.hd = false,
  });

  PosterImage.fromItem(MediaItem item, {Key? key, bool hd = false})
    : this(
        key: key,
        type: item.type,
        title: item.title,
        url: item.posterUrl,
        hd: hd,
      );

  final MediaType type;
  final String title;
  final String? url;

  /// Load a larger, sharper image (for hero cards and detail pages).
  final bool hd;

  @override
  Widget build(BuildContext context) {
    final placeholder = PosterPlaceholder(type: type, title: title);

    final original = url;
    if (original == null) return placeholder;

    // While the HD image loads (or if it fails), show the normal-size image,
    // which is usually already cached from the list screens.
    final fallback = hd
        ? CachedNetworkImage(
            imageUrl: original,
            fit: BoxFit.cover,
            errorWidget: (_, _, _) => placeholder,
          )
        : placeholder;

    return CachedNetworkImage(
      imageUrl: hd ? hdImageUrl(original) : original,
      fit: BoxFit.cover,
      placeholder: (_, _) => fallback,
      errorWidget: (_, _, _) => fallback,
    );
  }
}
