import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'notification_ids.dart';
import 'notification_permissions.dart';
import 'notification_plugin.dart';
import 'reading_alarm_channel.dart';

const _stoppedDetails = NotificationDetails(
  android: AndroidNotificationDetails(
    'reading_session',
    'Reading sessions',
    channelDescription: 'Tells you when a reading session stopped',
    importance: Importance.high,
    priority: Priority.high,
  ),
);

/// Schedules the "Still reading?" alarm at [at], and the "stopped" message
/// at [deadline] in case there is no answer.
Future<void> scheduleCheckIn({
  required String title,
  required DateTime at,
  required DateTime deadline,
}) async {
  final exact = await exactAlarmsAllowed();
  final mode = exact
      ? AndroidScheduleMode.alarmClock
      : AndroidScheduleMode.inexactAllowWhileIdle;
  final soon = DateTime.now().add(const Duration(seconds: 2));
  debugPrint(
    '[Session] check-in alarm set for $at, exact allowed: $exact, mode: $mode',
  );

  try {
    if (at.isAfter(soon)) {
      await notificationsPlugin.zonedSchedule(
        id: checkInNotificationId,
        title: 'Still reading?',
        body: 'Answer before the countdown ends or "$title" stops.',
        scheduledDate: tz.TZDateTime.from(at, tz.UTC),
        notificationDetails: readingAlarmDetails(at, deadline),
        androidScheduleMode: mode,
        payload: 'checkin',
      );
    }
    if (deadline.isAfter(soon)) {
      await notificationsPlugin.zonedSchedule(
        id: stoppedNotificationId,
        title: 'Reading session stopped',
        body: '"$title" had no answer. Open Bookmark to update your progress.',
        scheduledDate: tz.TZDateTime.from(deadline, tz.UTC),
        notificationDetails: _stoppedDetails,
        androidScheduleMode: mode,
        payload: 'checkin',
      );
    }
  } catch (e) {
    debugPrint('[Session] could not schedule the check-in: $e');
  }
}

/// Removes the ringing alarm only.
Future<void> cancelCheckInAlert() async {
  try {
    await notificationsPlugin.cancel(id: checkInNotificationId);
  } catch (_) {}
}

/// Removes the alarm and the "stopped" message.
Future<void> cancelCheckIn() async {
  try {
    await notificationsPlugin.cancel(id: checkInNotificationId);
    await notificationsPlugin.cancel(id: stoppedNotificationId);
  } catch (_) {}
}
