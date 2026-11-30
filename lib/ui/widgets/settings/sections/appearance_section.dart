import 'package:flutter/material.dart';

import '../accent/accent_picker.dart';
import '../settings_section.dart';
import '../theme_picker.dart';

/// You > Appearance: theme and accent colour.
class AppearanceSection extends StatelessWidget {
  const AppearanceSection({
    super.key,
    required this.mode,
    required this.onModeChanged,
  });

  final ThemeMode mode;
  final ValueChanged<ThemeMode> onModeChanged;

  @override
  Widget build(BuildContext context) => SettingsSection(
    title: 'Appearance',
    children: [
      ThemePicker(selected: mode, onChanged: onModeChanged),
      const AccentPicker(),
    ],
  );
}
