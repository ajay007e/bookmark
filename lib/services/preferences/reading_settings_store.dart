import 'package:shared_preferences/shared_preferences.dart';

import '../../models/reading_settings.dart';

// Saved on the phone. Changing these names would lose the user's choice.
const _checkInKey = 'readingCheckInMinutes';
const _answerKey = 'readingAnswerMinutes';

/// Reads the saved settings. Missing or unknown values become the defaults.
Future<ReadingSettings> loadReadingSettings() async {
  final prefs = SharedPreferencesAsync();
  final checkIn = await prefs.getInt(_checkInKey);
  final answer = await prefs.getInt(_answerKey);
  return ReadingSettings(
    checkInMinutes: checkInChoices.contains(checkIn)
        ? checkIn!
        : ReadingSettings.defaultCheckInMinutes,
    answerMinutes: answerChoices.contains(answer)
        ? answer!
        : ReadingSettings.defaultAnswerMinutes,
  );
}

Future<void> saveReadingSettings(ReadingSettings settings) async {
  final prefs = SharedPreferencesAsync();
  await prefs.setInt(_checkInKey, settings.checkInMinutes);
  await prefs.setInt(_answerKey, settings.answerMinutes);
}
