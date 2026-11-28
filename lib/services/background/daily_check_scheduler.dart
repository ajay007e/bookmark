import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

import '../preferences/daily_check_store.dart';
import 'background_tasks.dart';
import 'background_worker.dart';

/// Schedules the daily task (about every 24 hours, on a network connection).
Future<void> _registerDailyCheck() {
  return Workmanager().registerPeriodicTask(
    episodeCheckUniqueName,
    episodeCheckTaskName,
    frequency: const Duration(hours: 24),
    initialDelay: const Duration(hours: 1),
    constraints: Constraints(networkType: NetworkType.connected),
    // keep = if it is already scheduled, leave it alone
    existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
  );
}

Future<void> _cancelDailyCheck() =>
    Workmanager().cancelByUniqueName(episodeCheckUniqueName);

/// Call once at app start. Safe to call on every launch.
/// Follows the saved switch: on = scheduled, off = cancelled.
Future<void> initBackgroundWork() async {
  await Workmanager().initialize(callbackDispatcher);

  if (await isDailyCheckEnabled()) {
    await _registerDailyCheck();
  } else {
    await _cancelDailyCheck();
  }
}

/// Called by the You > New episodes switch. Saves the choice, then
/// schedules or cancels the daily task.
Future<void> setDailyCheck(bool enabled) async {
  await saveDailyCheckEnabled(enabled);
  if (enabled) {
    await _registerDailyCheck();
  } else {
    await _cancelDailyCheck();
  }
  debugPrint('[Worker] daily check ${enabled ? 'ON' : 'OFF'}');
}
