import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/labels.dart';
import '../../../providers/draft/draft_item.dart';
import '../../actions/tracking/draft_actions.dart';
import '../../actions/tracking/watch_actions.dart';
import 'tick_circle.dart';
import 'tick_spinner.dart';
import 'tick_state.dart';

/// The round tick next to the title.
/// - Movie not in your library: tap = Watched now (saves it, with Undo).
///   Long press shows the options.
/// - Book or series not in your library: tap adds it to Want, long press
///   shows the options.
/// - Saved movie or book: tap moves it along (see [tapTick]), long press
///   shows the options.
/// - Saved series: a status icon only. The status follows the episodes.
class WatchTick extends ConsumerStatefulWidget {
  const WatchTick({super.key, required this.item, this.episodes = const []});

  final MediaItem item;
  final List<Episode> episodes;

  @override
  ConsumerState<WatchTick> createState() => _WatchTickState();
}

class _WatchTickState extends ConsumerState<WatchTick> {
  bool _busy = false;

  TickState get _state => switch (widget.item.status) {
    Status.want => TickState.none,
    Status.inProgress => TickState.active,
    Status.done => TickState.done,
    Status.dropped => TickState.dropped,
  };

  /// Saves an item that is not in the library, with a spinner meanwhile.
  Future<void> _save(
    Future<void> Function(WidgetRef, MediaItem, ScaffoldMessengerState) action,
  ) async {
    final messenger = ScaffoldMessenger.of(context);

    setState(() => _busy = true);
    await action(ref, widget.item, messenger);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    if (_busy) return const TickSpinner();

    // Not in the library yet
    if (item.isDraft) {
      final isMovie = item.type == MediaType.movie;
      return Tooltip(
        message: isMovie
            ? 'Mark as watched'
            : 'Add to ${statusLabel(item.type, Status.want)}',
        child: TickCircle(
          state: TickState.none,
          size: 40,
          onTap: () => _save(isMovie ? watchDraftNow : addDraftToWant),
          onLongPress: () => showWatchMenu(context, ref, item, widget.episodes),
        ),
      );
    }

    // Series: shows the status, cannot be pressed.
    if (item.type == MediaType.series) {
      return Tooltip(
        message:
            '${statusLabel(item.type, item.status)} (follows your episodes)',
        child: TickCircle(state: _state, size: 40),
      );
    }

    return Semantics(
      label: statusLabel(item.type, item.status),
      child: TickCircle(
        state: _state,
        size: 40,
        activeIcon: item.type == MediaType.book
            ? Icons.auto_stories
            : Icons.play_arrow_rounded,
        onTap: () => tapTick(context, ref, item, widget.episodes),
        onLongPress: () => showWatchMenu(context, ref, item, widget.episodes),
      ),
    );
  }
}
