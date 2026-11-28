import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/regions.dart';
import '../../services/preferences/region_store.dart';

/// The streaming country the user picked. Saved on the phone.
final regionProvider = AsyncNotifierProvider<RegionNotifier, String>(
  RegionNotifier.new,
);

class RegionNotifier extends AsyncNotifier<String> {
  @override
  Future<String> build() async {
    final saved = await loadRegionCode();
    if (saved != null && regions.any((r) => r.code == saved)) return saved;
    return defaultRegion;
  }

  Future<void> set(String code) async {
    state = AsyncData(code); // open pages reload at once
    await saveRegionCode(code);
  }
}
