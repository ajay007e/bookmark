import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// The one plugin instance shared by all notification files.
final notificationsPlugin = FlutterLocalNotificationsPlugin();

/// The Android side of the plugin, or null on other systems.
AndroidFlutterLocalNotificationsPlugin? get androidNotifications =>
    notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
