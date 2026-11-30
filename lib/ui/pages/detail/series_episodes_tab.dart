import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/detail/season_detail.dart';
import '../../../models/detail/season_info.dart';
import '../../../providers/detail/series_providers.dart';
import '../../../services/series/last_watched.dart';
import '../../actions/detail/meta_actions.dart';
import '../../widgets/common/buttons/round_back_button.dart';
import '../../widgets/series/episode/episodes_placeholder.dart';
import '../../widgets/series/season/season_card.dart';
import '../../widgets/series/season/season_episode_list.dart';
import '../../widgets/series/season/season_strip.dart';
import '../../widgets/tracking/item_menu_button.dart';

/// The Episodes tab of a series page. The season cards stay at the top and
/// only the episodes scroll.
class SeriesEpisodesTab extends ConsumerStatefulWidget {
  const SeriesEpisodesTab({
    super.key,
    required this.item,
    required this.tabBar,
    required this.visit,
    required this.seasonInfos,
    required this.episodes,
    this.draftState,
    required this.onToggle,
    required this.onLongPress,
  });

  final MediaItem item;
  final PreferredSizeWidget tabBar;

  /// Changes each time the tab is tapped.
  final int visit;

  final List<SeasonInfo> seasonInfos; // from TMDB, empty while loading
  final List<Episode> episodes;

  /// Only set for a series that is not saved yet.
  final AsyncValue<List<Episode>>? draftState;

  final void Function(Episode episode, bool watched) onToggle;
  final ValueChanged<Episode> onLongPress;

  @override
  ConsumerState<SeriesEpisodesTab> createState() => _SeriesEpisodesTabState();
}

class _SeriesEpisodesTabState extends ConsumerState<SeriesEpisodesTab> {
  final _strip = ScrollController(); // the season cards
  final _list = ScrollController(); // the episodes
  final _targetKey = GlobalKey(); // the last watched episode

  int? _season; // null = the season of the last watched episode
  bool _focusPending = true;

  @override
  void didUpdateWidget(SeriesEpisodesTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.visit != widget.visit) {
      _season = null; // back to the last watched season
      _focusPending = true;
    }
  }

  @override
  void dispose() {
    _strip.dispose();
    _list.dispose();
    super.dispose();
  }

  /// Brings a season card to the left edge of the strip.
  void _focusStrip(int index) {
    if (!_strip.hasClients) return;
    final max = _strip.position.maxScrollExtent;
    _strip.jumpTo((index * (SeasonCard.width + 12)).clamp(0.0, max).toDouble());
  }

  /// Puts the last watched episode at the top of the list, or the first
  /// episode when [toLast] is false.
  void _focusList({required bool toLast}) {
    final ctx = toLast ? _targetKey.currentContext : null;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx, alignment: 0, duration: Duration.zero);
    } else if (_list.hasClients) {
      _list.jumpTo(0);
    }
  }

  void _selectSeason(int season, Episode? last) {
    setState(() => _season = season);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focusList(toLast: last != null && last.seasonNumber == season);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final eps = widget.episodes;

    final seasons = eps.map((e) => e.seasonNumber).toSet().toList()..sort();
    final last = lastWatchedEpisode(eps);
    final shown =
        _season ??
        last?.seasonNumber ??
        (seasons.isEmpty ? null : seasons.first);
    final inSeason = eps.where((e) => e.seasonNumber == shown).toList();
    // The last watched episode only gets its key in the season it belongs to.
    final targetId = (last != null && last.seasonNumber == shown)
        ? last.id
        : null;

    // Posters, episode images, ratings and descriptions for the shown season.
    SeasonDetail? detail;
    if (shown != null) {
      final key = (tmdbId: item.externalId, season: shown);
      detail = ref
          .watch(seasonDetailProvider(key))
          .maybeWhen<SeasonDetail?>(data: (d) => d, orElse: () => null);

      ref.listen<AsyncValue<SeasonDetail>>(
        seasonDetailProvider(key),
        (_, state) =>
            saveEpisodeRuntimes(ref, widget.item, eps, key.season, state),
      );
    }

    // When the tab opens: show the last watched season and episode at the top.
    if (_focusPending && eps.isNotEmpty) {
      _focusPending = false;
      final index = seasons.indexOf(shown ?? -1);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _focusStrip(index < 0 ? 0 : index);
        _focusList(toLast: targetId != null);
      });
    }

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: const RoundBackButton(),
        actions: [ItemMenuButton(item: item)],
        title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        bottom: widget.tabBar,
      ),
      body: eps.isEmpty
          ? EpisodesPlaceholder(draftState: widget.draftState)
          : Column(
              children: [
                SeasonStrip(
                  controller: _strip,
                  seasons: seasons,
                  episodes: eps,
                  infos: widget.seasonInfos,
                  selected: shown,
                  onSelected: (s) => _selectSeason(s, last),
                ),
                const Divider(height: 1),
                Expanded(
                  child: SeasonEpisodeList(
                    controller: _list,
                    series: item,
                    all: eps,
                    season: inSeason,
                    detail: detail,
                    targetId: targetId,
                    targetKey: _targetKey,
                    onToggle: widget.onToggle,
                    onLongPress: widget.onLongPress,
                  ),
                ),
              ],
            ),
    );
  }
}
