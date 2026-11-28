import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'notification_image.dart';
import 'notification_plugin.dart';

/// [id] is the series, which is opened when the notification is tapped.
Future<void> showNewEpisodes({
  required int id,
  required String title,
  required String body,
  String? imageUrl,
}) async {
  final picture = await downloadNotificationImage(imageUrl);

  final details = AndroidNotificationDetails(
    'new_episodes',
    'New episodes',
    channelDescription: 'Tells you when a series you follow has a new episode',
    importance: Importance.defaultImportance,
    styleInformation: picture == null
        ? BigTextStyleInformation(body)
        : BigPictureStyleInformation(
            picture,
            contentTitle: title,
            summaryText: body,
          ),
  );

  await notificationsPlugin.show(
    id: id,
    title: title,
    body: body,
    notificationDetails: NotificationDetails(android: details),
    payload: '$id',
  );
}
