import 'package:shared_preferences/shared_preferences.dart';

// Saved on the phone. Changing this name would lose the user's choice.
const _key = 'accent';

/// The saved accent colour, or null when the user never picked one.
Future<String?> loadAccentId() => SharedPreferencesAsync().getString(_key);

Future<void> saveAccentId(String id) =>
    SharedPreferencesAsync().setString(_key, id);
