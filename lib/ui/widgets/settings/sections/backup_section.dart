import 'package:flutter/material.dart';

import '../settings_section.dart';
import '../settings_tile.dart';

/// You > Backup and data: export and import.
class BackupSection extends StatelessWidget {
  const BackupSection({
    super.key,
    required this.onExport,
    required this.onImport,
  });

  final VoidCallback onExport;
  final VoidCallback onImport;

  @override
  Widget build(BuildContext context) => SettingsSection(
    title: 'Backup and data',
    children: [
      SettingsTile(
        icon: Icons.file_upload_outlined,
        title: 'Export to JSON',
        subtitle: 'Save everything, including watch history',
        trailing: const Icon(Icons.chevron_right),
        onTap: onExport,
      ),
      SettingsTile(
        icon: Icons.file_download_outlined,
        title: 'Import from JSON',
        subtitle: 'Restore from a backup file',
        trailing: const Icon(Icons.chevron_right),
        onTap: onImport,
      ),
    ],
  );
}
