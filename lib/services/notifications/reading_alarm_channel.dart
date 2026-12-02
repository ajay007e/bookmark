import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// Android keeps a channel's sound once it exists. Changing the sound or
// vibration needs a new id, and the old id belongs in the list below.
const _channelId = 'reading_alarm_v6';
const _alarmSound = RawResourceAndroidNotificationSound('alarm_ring');

const _oldChannels = [
  'reading_checkin_alarm',
  'reading_checkin_alarm_v2',
  'reading_alarm_v3',
  'reading_alarm_v4',
  'reading_alarm_v5',
];
const _oldSounds = ['alarm', 'notification', 'silent'];
const _oldVibrations = ['off', 'gentle', 'standard', 'strong'];

Int64List _vibration() =>
    Int64List.fromList([0, 800, 400, 800, 400, 800, 400, 800]);

/// Channels made by earlier versions of the app, which are removed.
List<String> get oldAlarmChannelIds => [
  ..._oldChannels,
  for (final s in _oldSounds)
    for (final v in _oldVibrations) 'reading_alarm_${s}_$v',
];

final readingAlarmChannel = AndroidNotificationChannel(
  _channelId,
  'Reading alarm',
  description: 'Rings like an alarm when a reading session asks if you are still reading',
  importance: Importance.max,
  playSound: true,
  sound: _alarmSound,
  audioAttributesUsage: AudioAttributesUsage.alarm,
  enableVibration: true,
  vibrationPattern: _vibration(),
);

/// The ringing check-in, shown at [at] with a countdown to [deadline].
NotificationDetails readingAlarmDetails(DateTime at, DateTime deadline) {
  return NotificationDetails(
    android: AndroidNotificationDetails(
      _channelId,
      'Reading alarm',
      importance: Importance.max,
      priority: Priority.max,
      category: AndroidNotificationCategory.alarm,
      audioAttributesUsage: AudioAttributesUsage.alarm,
      sound: _alarmSound,
      playSound: true,
      enableVibration: true,
      vibrationPattern: _vibration(),
      additionalFlags: Int32List.fromList(<int>[4]),
      fullScreenIntent: true,
      visibility: NotificationVisibility.public,
      ongoing: true,
      autoCancel: true,
      timeoutAfter: deadline.difference(at).inMilliseconds,
      showWhen: true,
      when: deadline.millisecondsSinceEpoch,
      usesChronometer: true,
      chronometerCountDown: true,
    ),
  );
}
