import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import '../../../../models/detail/season_detail.dart';
import '../../tracking/tick_circle.dart';
import '../../tracking/tick_state.dart';
import 'episode_still.dart';
import 'episode_summary.dart';
import '../../../../data/database/episode_status.dart';

/// image | n. title / rating · date · runtime / description | tick
/// Tap the text to expand a long description. Tap the tick to mark it watched
/// now, long press it to choose "watched now" or "watched earlier".
class EpisodeCard extends StatefulWidget {
  const EpisodeCard({
    super.key,
    required this.episode,
    this.detail,
    required this.onToggle,
    this.onLongPress,
  });

  final Episode episode; // from the database (watched or not)
  final EpisodeDetail? detail; // from TMDB, null while loading or offline
  final ValueChanged<bool> onToggle; // true = mark watched now, false = unmark
  final VoidCallback? onLongPress; // asks "now or earlier"

  @override
  State<EpisodeCard> createState() => _EpisodeCardState();
}

class _EpisodeCardState extends State<EpisodeCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final e = widget.episode;
    final d = widget.detail;
    final aired = e.hasAiredBy(DateTime.now());
    final hasOverview = (d?.overview ?? '').isNotEmpty;

    return InkWell(
      onTap: hasOverview ? () => setState(() => _open = !_open) : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Opacity(
                opacity: aired ? 1 : 0.55,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EpisodeStill(url: d?.stillUrl),
                    const SizedBox(width: 12),
                    Expanded(
                      child: EpisodeSummary(
                        episode: e,
                        detail: d,
                        aired: aired,
                        expanded: _open,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 2),
              child: TickCircle(
                state: e.watched ? TickState.done : TickState.none,
                size: 36,
                // Episodes that have not aired cannot be ticked.
                onTap: aired ? () => widget.onToggle(!e.watched) : null,
                // "Watched now" or "watched earlier" is only asked before
                // marking.
                onLongPress: (aired && !e.watched) ? widget.onLongPress : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
