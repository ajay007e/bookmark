import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../providers/core/database_provider.dart';
import '../../providers/reading/reading_session_provider.dart';
import '../../ui/actions/series_actions.dart' show confirmDialog;
import '../../models/reading/progress_result.dart';
import '../../ui/widgets/reading/progress/progress_sheet.dart';
import '../ready_context.dart';

bool _open = false;

/// After a session stopped on its own, asks how far the user read and saves it.
Future<void> showPendingUpdate(WidgetRef ref) async {
  if (_open) return;
  _open = true;
  try {
    final notifier = ref.read(readingSessionProvider.notifier);
    final pending = ref.read(readingSessionProvider).pending;
    if (pending == null) return;

    final ctx = await readyContext();
    if (ctx == null || !ctx.mounted) return;

    final db = ref.read(databaseProvider);
    final item = await db.watchItem(pending.itemId).first;
    if (item == null || item.status != Status.inProgress) {
      await notifier.clearPending();
      return;
    }
    if (!ctx.mounted) return;

    ProgressResult? result;
    do {
      result = await showProgressSheet(
        ctx,
        item: item,
        starting: false,
        fixedMinutes: pending.minutes >= 1 ? pending.minutes : null,
        mandatory: true,
      );
    } while (result == null && ctx.mounted);
    if (result == null) return;

    final atEnd = await db.saveProgress(
      item.id,
      unit: result.unit,
      pageCount: result.pageCount,
      value: result.value,
      minutes: result.minutes,
      readAt: pending.endedAt,
    );
    await notifier.clearPending();

    if (atEnd && ctx.mounted) {
      final finished = await confirmDialog(
        ctx,
        title: 'Finished?',
        message: 'You reached the end of "${item.title}". Mark it as read now?',
        yes: 'Mark as read',
      );
      if (finished) await db.markBookRead(item.id, counted: true);
    }
  } finally {
    _open = false;
  }
}
