import 'notification_plugin.dart';

Future<void> requestNotificationPermission() async {
  await androidNotifications?.requestNotificationsPermission();
}

/// Whether Android lets the app ring at an exact time.
Future<bool> exactAlarmsAllowed() async {
  final android = androidNotifications;
  try {
    return await android?.canScheduleExactNotifications() ?? false;
  } catch (_) {
    return false;
  }
}

Future<void> openExactAlarmSettings() async {
  try {
    await androidNotifications?.requestExactAlarmsPermission();
  } catch (_) {}
}
