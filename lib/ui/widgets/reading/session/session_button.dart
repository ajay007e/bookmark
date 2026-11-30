import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/database/app_database.dart';
import '../../../../providers/reading/reading_session_provider.dart';
import '../../../actions/reading/reading_actions.dart';
import '../../../actions/reading/session_actions.dart';
import 'elapsed_text.dart';
import 'session_ring.dart';

/// The round button on a book's page. Tap starts or stops a reading session,
/// long press updates the progress.
class SessionButton extends ConsumerWidget {
  const SessionButton({super.key, required this.item});

  final MediaItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final s = ref.watch(readingSessionProvider).session;
    final running = s != null && s.itemId == item.id;

    final labelStyle = Theme.of(context).textTheme.labelSmall?.copyWith(
      fontSize: 10,
      fontWeight: FontWeight.w800,
      color: running ? scheme.onPrimary : scheme.onSurface,
    );

    return Semantics(
      button: true,
      label: running ? 'Stop reading session' : 'Start reading session',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => running
            ? stopSession(context, ref, item)
            : startSession(context, ref, item),
        onLongPress: running
            ? null
            : () => updateProgressFlow(context, ref, item),
        child: SessionRing(
          fraction: item.progressFraction,
          running: running,
          child: running
              ? ElapsedText(
                  since: s.startedAt,
                  compact: true,
                  style: labelStyle,
                )
              : Text('${item.percentDone}%', style: labelStyle),
        ),
      ),
    );
  }
}
