import 'package:flutter/material.dart';

import '../../../../models/detail/watch_options.dart';
import 'watch_provider_logo.dart';

/// One labelled row of services, like "Stream". Hidden when it is empty.
class WatchProviderGroup extends StatelessWidget {
  const WatchProviderGroup({
    super.key,
    required this.label,
    required this.providers,
    required this.onTap,
  });

  final String label;
  final List<WatchProvider> providers;

  /// Called when any logo is tapped.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (providers.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 56,
            child: Text(label, style: Theme.of(context).textTheme.labelLarge),
          ),
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final p in providers)
                  WatchProviderLogo(provider: p, onTap: onTap),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
