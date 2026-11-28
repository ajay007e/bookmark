import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../config/regions.dart';

const _key = 'watchRegion';

/// The streaming country the user picked. Saved on the phone.
final regionProvider = AsyncNotifierProvider<RegionNotifier, String>(
  RegionNotifier.new,
);

class RegionNotifier extends AsyncNotifier<String> {
  final _prefs = SharedPreferencesAsync();

  @override
  Future<String> build() async {
    final saved = await _prefs.getString(_key);
    if (saved != null && regions.any((r) => r.code == saved)) return saved;
    return defaultRegion;
  }

  Future<void> set(String code) async {
    state = AsyncData(code); // open pages reload at once
    await _prefs.setString(_key, code);
  }
}
