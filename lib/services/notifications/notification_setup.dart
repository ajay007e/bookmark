import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;

import 'notification_ids.dart';
import 'notification_plugin.dart';
import 'reading_alarm_channel.dart';

String? _payloadOf(NotificationResponse response) =>
    response.actionId == stopActionId ? 'stop' : response.payload;

/// Call once per isolate before using notifications.
Future<void> initNotifications({void Function(String? payload)? onTap}) async {
  tzdata.initializeTimeZones();
  const settings = InitializationSettings(
    android: AndroidInitializationSettings('@mipmap/ic_launcher'),
  );
  await notificationsPlugin.initialize(
    settings: settings,
    onDidReceiveNotificationResponse: (response) =>
        onTap?.call(_payloadOf(response)),
  );

  final android = androidNotifications;
  try {
    await android?.createNotificationChannel(readingAlarmChannel);
    for (final id in oldAlarmChannelIds) {
      await android?.deleteNotificationChannel(channelId: id);
    }
  } catch (e) {
    debugPrint('[Session] channel setup failed: $e');
  }
}

/// The payload of the notification that opened the app, if one did.
Future<String?> notificationLaunchPayload() async {
  final details = await notificationsPlugin.getNotificationAppLaunchDetails();
  if (details == null || !details.didNotificationLaunchApp) return null;
  final response = details.notificationResponse;
  return response == null ? null : _payloadOf(response);
}
