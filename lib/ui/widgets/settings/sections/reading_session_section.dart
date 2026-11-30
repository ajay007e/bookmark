import 'package:flutter/material.dart';

import '../../../../core/format.dart';
import '../../../../models/reading_settings.dart';
import '../settings_section.dart';
import '../settings_tile.dart';

/// You > Reading session: how often it checks in.
class ReadingSessionSection extends StatelessWidget {
  const ReadingSessionSection({
    super.key,
    required this.settings,
    required this.onTap,
  });

  final ReadingSettings settings;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SettingsSection(
    title: 'Reading session',
    children: [
      SettingsTile(
        icon: Icons.timer_outlined,
        title: 'Check-in timing',
        subtitle:
            'Every ${minutesLabel(settings.checkInMinutes)}, '
            '${minutesLabel(settings.answerMinutes)} to answer',
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    ],
  );
}
