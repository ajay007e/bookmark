import 'package:flutter/material.dart';

import '../../../../config/regions.dart';
import '../settings_section.dart';
import '../settings_tile.dart';

/// You > Streaming: the country.
class StreamingSection extends StatelessWidget {
  const StreamingSection({
    super.key,
    required this.region,
    required this.onTap,
  });

  final String region; // country code, for example "AU"
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SettingsSection(
    title: 'Streaming',
    children: [
      SettingsTile(
        icon: Icons.public,
        title: 'Region',
        subtitle: '${regionName(region)} ($region)',
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    ],
  );
}
