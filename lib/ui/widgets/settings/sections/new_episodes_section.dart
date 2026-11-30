import 'package:flutter/material.dart';

import '../settings_section.dart';
import '../settings_tile.dart';

/// You > New episodes: the daily check switch.
class NewEpisodesSection extends StatelessWidget {
  const NewEpisodesSection({
    super.key,
    required this.enabled,
    required this.onChanged,
  });

  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => SettingsSection(
    title: 'New episodes',
    children: [
      SettingsTile(
        icon: Icons.notifications_active_outlined,
        title: 'Daily check',
        subtitle: enabled
            ? 'On: checks about once a day'
            : 'Off: no new-episode notifications',
        trailing: Switch(value: enabled, onChanged: onChanged),
        onTap: () => onChanged(!enabled),
      ),
    ],
  );
}
