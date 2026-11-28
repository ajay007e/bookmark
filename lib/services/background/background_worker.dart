import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

import 'background_tasks.dart';
import 'episode_check_job.dart';

/// This function is the entry point for ALL background work.
/// `@pragma('vm:entry-point')` stops Dart from removing it in release
/// builds, because nothing in the app calls it directly (Android does).
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    debugPrint('[Worker] started: $task');
    try {
      if (task == episodeCheckTaskName) return await runEpisodeCheck();
      return true;
    } catch (e, st) {
      debugPrint('[Worker] failed: $e\n$st');
      return false;
    }
  });
}
