import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/app_database.dart';
import '../../../../providers/reading/reading_session_provider.dart';
import '../../../actions/reading/session_actions.dart';
import 'elapsed_text.dart';

/// "Start session", or the running time with a stop icon, on a hero card.
class HeroSessionButton extends ConsumerWidget {
  const HeroSessionButton({super.key, required this.item});

  final MediaItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(readingSessionProvider).session;
    final running = s != null && s.itemId == item.id;
    final style = TextButton.styleFrom(foregroundColor: Colors.white);

    if (running) {
      return TextButton.icon(
        style: style,
        icon: const Icon(Icons.stop_circle_outlined),
        label: ElapsedText(since: s.startedAt),
        onPressed: () => stopSession(context, ref, item),
      );
    }
    return TextButton.icon(
      style: style,
      icon: const Icon(Icons.timer_outlined),
      label: const Text('Start session'),
      onPressed: () => startSession(context, ref, item),
    );
  }
}
