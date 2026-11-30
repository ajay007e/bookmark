import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/backup/backup_service.dart';
import '../../providers/core/database_provider.dart';

/// You > Backup and data > Export to JSON.
Future<void> exportBackupFlow(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    await exportBackup(ref.read(databaseProvider));
  } catch (e) {
    messenger.showSnackBar(
      SnackBar(content: Text('Could not export your data: $e')),
    );
  }
}
