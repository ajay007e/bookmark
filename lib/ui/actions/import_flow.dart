import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/backup/importing/analyze_backup.dart';
import '../../data/backup/importing/apply_backup.dart';
import '../../data/backup/importing/backup_file.dart';
import '../../data/backup/importing/import_preview.dart';
import '../../providers/core/database_provider.dart';
import '../widgets/backup/import_choice_sheet.dart';
import '../widgets/backup/import_message.dart';
import '../widgets/common/dialogs/blocking_spinner.dart';
import '../widgets/common/dialogs/confirm_dialog.dart';

/// You > Backup and data > Import from JSON.
/// Picks a file, checks it, asks only if something conflicts, then imports.
Future<void> importBackupFlow(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.of(context);
  final db = ref.read(databaseProvider);

  void say(String text) =>
      messenger.showSnackBar(SnackBar(content: Text(text)));

  // 1. Pick the file and read it.
  final List<PlatformFile> picked = await FilePicker.pickFiles(
    type: FileType.any,
  );
  if (picked.isEmpty) return;

  final bytes = await picked.first.readAsBytes();
  if (bytes.isEmpty) {
    say('The selected file is empty.');
    return;
  }

  // 2. Check it and compare with the library.
  final ImportPreview preview;
  try {
    preview = await db.analyzeBackup(BackupFile.parse(utf8.decode(bytes)));
  } on FormatException catch (e) {
    say(e.message);
    return;
  } catch (_) {
    say('Could not read that backup.');
    return;
  }
  if (!context.mounted) return;

  // 3. Decide.
  var choice = ImportChoice.merge; // only matters when there are conflicts
  if (preview.conflicts.isNotEmpty) {
    final answer = await askImportChoice(context, preview);
    if (answer == null) return; // cancelled
    choice = answer;
  } else if (preview.newItems.isNotEmpty) {
    final ok = await confirmDialog(
      context,
      title: 'Import backup?',
      message: importMessage(preview),
      yes: 'Import',
    );
    if (!ok) return;
  }
  if (!context.mounted) return;

  // 4. Import, with a spinner. One transaction: all or nothing.
  showBlockingSpinner(context);
  try {
    final report = await db.applyBackup(preview, choice);
    say(report.summary);
  } catch (e) {
    say('Import failed. Nothing was changed. ($e)');
  } finally {
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
  }
}
