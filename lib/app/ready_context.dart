import 'package:flutter/widgets.dart';

import 'router.dart';

/// A context that can show dialogs. Waits up to 5 seconds for the app to
/// appear, and gives null if it doesn't.
Future<BuildContext?> readyContext() async {
  for (var i = 0; i < 20; i++) {
    final ctx =
        appRouter.routerDelegate.navigatorKey.currentState?.overlay?.context;
    if (ctx != null) return ctx;
    await Future<void>.delayed(const Duration(milliseconds: 250));
  }
  return null;
}
