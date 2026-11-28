import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'notification_ids.dart';
import 'notification_plugin.dart';

/// The running timer of a reading session, with a Stop button.
Future<void> showSessionNotification({
  required int itemId,
  required String title,
  required DateTime startedAt,
}) async {
  try {
    await notificationsPlugin.show(
      id: sessionNotificationId,
      title: 'Reading session',
      body: title,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'reading_timer',
          'Reading timer',
          channelDescription: 'Shows the running time of a reading session',
          importance: Importance.low,
          priority: Priority.low,
          ongoing: true,
          autoCancel: false,
          onlyAlertOnce: true,
          showWhen: true,
          when: startedAt.millisecondsSinceEpoch,
          usesChronometer: true,
          visibility: NotificationVisibility.public,
          actions: const [
            AndroidNotificationAction(
              stopActionId,
              'Stop',
              showsUserInterface: true,
              cancelNotification: false,
            ),
          ],
        ),
      ),
      payload: '$itemId',
    );
  } catch (_) {}
}

Future<void> cancelSessionNotification() async {
  try {
    await notificationsPlugin.cancel(id: sessionNotificationId);
  } catch (_) {}
}
