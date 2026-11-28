import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/labels.dart';
import '../../actions/draft_actions.dart';
import 'tick_circle.dart';
import 'tick_spinner.dart';
import 'tick_state.dart';

/// The tick for an item that is not in your library yet.
/// Tap = add it to Want. Nothing else is saved.
class DraftTick extends ConsumerStatefulWidget {
  const DraftTick({super.key, required this.item});

  final MediaItem item;

  @override
  ConsumerState<DraftTick> createState() => _DraftTickState();
}

class _DraftTickState extends ConsumerState<DraftTick> {
  bool _saving = false;

  Future<void> _add() async {
    final messenger = ScaffoldMessenger.of(context);

    setState(() => _saving = true);
    final added = await addDraftToWant(ref, widget.item, messenger);
    // Once added, the page switches to the saved item by itself.
    if (added || !mounted) return;
    setState(() => _saving = false);
    showAddFailed(messenger);
  }

  @override
  Widget build(BuildContext context) {
    if (_saving) return const TickSpinner();

    return Tooltip(
      message: 'Add to ${statusLabel(widget.item.type, Status.want)}',
      child: TickCircle(state: TickState.none, size: 40, onTap: _add),
    );
  }
}
