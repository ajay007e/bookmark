import 'package:shared_preferences/shared_preferences.dart';

// Saved on the phone. Changing this name would lose the user's choice.
const _key = 'themeMode';

/// The saved theme, or null when the user never picked one.
Future<String?> loadThemeModeName() => SharedPreferencesAsync().getString(_key);

Future<void> saveThemeModeName(String name) =>
    SharedPreferencesAsync().setString(_key, name);
