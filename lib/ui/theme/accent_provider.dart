import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../services/preferences/accent_store.dart';
import 'accent_options.dart';

/// The accent colour the user picked. Saved on the phone.
final accentProvider = NotifierProvider<AccentNotifier, AccentOption>(
  AccentNotifier.new,
);

class AccentNotifier extends Notifier<AccentOption> {
  @override
  AccentOption build() {
    _load(); // read the saved choice in the background
    return accentOptions.first;
  }

  Future<void> _load() async {
    final saved = await loadAccentId();
    state =
        accentOptions.where((a) => a.id == saved).firstOrNull ??
        accentOptions.first;
  }

  Future<void> set(AccentOption option) async {
    state = option; // the whole app re-colours immediately
    await saveAccentId(option.id);
  }
}
