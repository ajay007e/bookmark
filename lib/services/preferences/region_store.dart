import 'package:shared_preferences/shared_preferences.dart';

// Saved on the phone. Changing this name would lose the user's choice.
const _key = 'watchRegion';

/// The saved streaming country, or null when the user never picked one.
Future<String?> loadRegionCode() => SharedPreferencesAsync().getString(_key);

Future<void> saveRegionCode(String code) =>
    SharedPreferencesAsync().setString(_key, code);
