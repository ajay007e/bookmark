import 'package:shared_preferences/shared_preferences.dart';

/// Where the time of the last successful check is saved (milliseconds).
const String lastCheckKey = 'lastEpisodeCheck';

/// Where the You > New episodes switch is saved (true = on).
const String dailyCheckKey = 'dailyCheckEnabled';

/// Whether the daily check is switched on. On by default.
Future<bool> isDailyCheckEnabled() async =>
    await SharedPreferencesAsync().getBool(dailyCheckKey) ?? true;

Future<void> saveDailyCheckEnabled(bool enabled) =>
    SharedPreferencesAsync().setBool(dailyCheckKey, enabled);

/// When the last successful check started, or null before the first one.
Future<DateTime?> loadLastCheck() async {
  final millis = await SharedPreferencesAsync().getInt(lastCheckKey);
  return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
}

Future<void> saveLastCheck(DateTime time) =>
    SharedPreferencesAsync().setInt(lastCheckKey, time.millisecondsSinceEpoch);
