import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../models/detail/watch_options.dart';

/// A tappable logo of one streaming service, or its first letter.
class WatchProviderLogo extends StatelessWidget {
  const WatchProviderLogo({
    super.key,
    required this.provider,
    required this.onTap,
  });

  final WatchProvider provider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final logo = provider.logoUrl;
    final name = provider.name;

    return Tooltip(
      message: name,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            width: 44,
            height: 44,
            child: logo == null
                ? ColoredBox(
                    color: scheme.surfaceContainerHighest,
                    child: Center(
                      child: Text(
                        name.isEmpty ? '?' : name[0],
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  )
                : CachedNetworkImage(
                    imageUrl: logo,
                    fit: BoxFit.cover,
                    errorWidget: (_, _, _) =>
                        ColoredBox(color: scheme.surfaceContainerHighest),
                  ),
          ),
        ),
      ),
    );
  }
}
