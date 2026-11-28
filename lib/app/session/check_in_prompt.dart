import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/reading/reading_session.dart';
import '../../providers/reading/reading_session_provider.dart';
import '../../services/notifications/check_in_notification.dart';
import '../../ui/widgets/reading/check_in/check_in_dialog.dart';
import '../ready_context.dart';
import 'pending_update_prompt.dart';

bool _open = false;

/// Whether the "Still reading?" dialog is on screen.
bool get isCheckInOpen => _open;

/// Asks "Still reading?" and continues or stops the session.
Future<void> runCheckIn(WidgetRef ref, ReadingSession session) async {
  final ctx = await readyContext();
  if (ctx == null || !ctx.mounted) return;

  _open = true;
  bool stillReading;
  try {
    stillReading = await showCheckInDialog(
      ctx,
      session.deadline,
      session.answerWithin,
    );
  } finally {
    _open = false;
  }
  await cancelCheckInAlert();

  final notifier = ref.read(readingSessionProvider.notifier);
  if (stillReading) {
    await notifier.confirm();
  } else {
    await notifier.autoStop();
  }
  await showPendingUpdate(ref);
}
