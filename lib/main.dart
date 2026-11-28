import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/notification_taps.dart';
import 'services/background/daily_check_scheduler.dart';
import 'services/notifications/notification_permissions.dart';
import 'services/notifications/notification_setup.dart';

/// Sets up notifications and background work, then starts the app.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initNotifications(onTap: handleNotificationPayload);
  await requestNotificationPermission();
  await initBackgroundWork();

  final launchPayload = await notificationLaunchPayload();

  runApp(const ProviderScope(child: BookmarkApp()));

  if (launchPayload != null) {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => handleNotificationPayload(launchPayload),
    );
  }
}
