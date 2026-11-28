import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/reading/reading_session_state.dart';
import '../providers/reading/reading_session_provider.dart';
import '../ui/theme/accent_provider.dart';
import '../ui/theme/app_theme.dart';
import '../ui/theme/theme_provider.dart';
import 'app_ref.dart';
import 'router.dart';
import 'session/session_listener.dart';

/// The root widget: theme, router and the reading session prompts.
class BookmarkApp extends ConsumerWidget {
  const BookmarkApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    appRef = ref;
    final themeMode = ref.watch(themeModeProvider);
    final seed = ref.watch(accentProvider).color;

    ref.listen<ReadingSessionState>(
      readingSessionProvider,
      (previous, next) => onSessionChanged(ref, previous, next),
    );

    return MaterialApp.router(
      title: 'Bookmark',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(seed),
      darkTheme: buildDarkTheme(seed),
      themeMode: themeMode,
      routerConfig: appRouter,
    );
  }
}
