import 'package:flutter/material.dart';

import '../settings_section.dart';
import '../settings_tile.dart';

/// You > About: version and credits.
class AboutSection extends StatelessWidget {
  const AboutSection({
    super.key,
    required this.version,
    required this.onShowCredits,
  });

  final String version; // empty while it loads
  final VoidCallback onShowCredits;

  @override
  Widget build(BuildContext context) => SettingsSection(
    title: 'About',
    children: [
      SettingsTile(
        icon: Icons.info_outline,
        title: 'Version',
        subtitle: version.isEmpty ? '...' : version,
      ),
      SettingsTile(
        icon: Icons.favorite_outline,
        title: 'Credits and data sources',
        trailing: const Icon(Icons.chevron_right),
        onTap: onShowCredits,
      ),
    ],
  );
}
