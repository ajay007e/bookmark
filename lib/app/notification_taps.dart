import '../models/reading/reading_session.dart';
import '../providers/core/database_provider.dart';
import '../providers/reading/reading_session_provider.dart';
import '../ui/actions/reading/session_actions.dart';
import '../data/database/app_database.dart';
import 'app_ref.dart';
import 'ready_context.dart';
import 'router.dart';

/// What happens when a notification, or its Stop button, is tapped.
void handleNotificationPayload(String? payload) {
  if (payload == 'stop') {
    _stopFromNotification();
    return;
  }
  openSeriesFromPayload(payload);
}

/// A new episode notification carries the id of its series.
void openSeriesFromPayload(String? payload) {
  final id = int.tryParse(payload ?? '');
  if (id == null) return;
  appRouter.push('/item/$id');
}

Future<void> _stopFromNotification() async {
  // The app may still be starting, so wait for the saved session to load.
  ReadingSession? session;
  for (var i = 0; i < 20; i++) {
    session = appRef?.read(readingSessionProvider).session;
    if (session != null) break;
    await Future<void>.delayed(const Duration(milliseconds: 250));
  }
  final ref = appRef;
  if (ref == null || session == null) return;

  final item = await ref.read(databaseProvider).watchItem(session.itemId).first;
  if (item == null) return;
  final ctx = await readyContext();
  if (ctx == null || !ctx.mounted) return;
  await stopSession(ctx, ref, item);
}
