import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/database/app_database.dart';
import '../../../models/detail/series_info.dart';
import '../../../providers/detail/series_providers.dart';
import '../../../providers/draft/draft_item.dart';
import '../../../providers/draft/draft_saving.dart';
import '../../../providers/draft/draft_series.dart';
import '../../actions/detail/meta_actions.dart';
import '../../actions/series/draft_cover_mixin.dart';
import '../../actions/series/episode_actions.dart';
import '../../widgets/common/loading_cover.dart';
import 'series_details_tab.dart';
import 'series_episodes_tab.dart';

/// A series page with its Details and Episodes tabs.
class SeriesDetailView extends ConsumerStatefulWidget {
  const SeriesDetailView({super.key, required this.item});

  final MediaItem item;

  @override
  ConsumerState<SeriesDetailView> createState() => _SeriesDetailViewState();
}

class _SeriesDetailViewState extends ConsumerState<SeriesDetailView>
    with SingleTickerProviderStateMixin, DraftCoverMixin<SeriesDetailView> {
  late final TabController _tabs = TabController(length: 2, vsync: this);

  /// Goes up on every tap on the Episodes tab, so the tab shows the last
  /// watched episode again.
  int _episodesVisit = 0;

  // The last episode list we showed. Used while the saved list is loading,
  // so the page never goes empty when a draft becomes a saved series.
  List<Episode> _lastEps = const [];

  MediaItem get item => widget.item;

  @override
  bool get isDraftSeries => widget.item.isDraft;

  @override
  void didUpdateWidget(SeriesDetailView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The draft just became a saved series. If nothing started the spinner
    // yet (for example the tick was used), start it now.
    if (oldWidget.item.isDraft && !widget.item.isDraft && !covering) {
      cover();
    }
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  void _onTab(int index) {
    setState(() {
      if (index == 1) _episodesVisit++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final info = ref.watch(seriesInfoProvider(item.externalId));
    final loaded = info.maybeWhen<SeriesInfo?>(
      data: (i) => i,
      orElse: () => null,
    );

    // true while an unsaved series is being saved (set by the mark actions).
    final saving = ref.watch(draftSavingProvider);
    ref.listen<bool>(draftSavingProvider, (_, isSaving) {
      if (isSaving && item.isDraft && !covering && mounted) {
        setState(cover);
      }
    });

    // A series that is not saved yet shows episodes fetched from TMDB.
    final AsyncValue<List<Episode>> epsState = item.isDraft
        ? ref.watch(draftEpisodesProvider(item.externalId))
        : ref.watch(episodesProvider(item.id));

    final fresh = epsState.maybeWhen<List<Episode>?>(
      data: (l) => l,
      orElse: () => null,
    );

    // The series is saved a moment before its episodes, so for an instant the
    // saved list is empty. While covering, ignore that and keep showing the
    // previous list.
    final eps = (fresh != null && (fresh.isNotEmpty || !covering))
        ? fresh
        : _lastEps;
    _lastEps = eps;

    scheduleUncover(
      saving: saving,
      episodesReady: fresh != null && fresh.isNotEmpty,
    );

    ref.listen<AsyncValue<SeriesInfo>>(
      seriesInfoProvider(item.externalId),
      (_, next) => saveSeriesMeta(ref, item, next),
    );

    final tabBar = TabBar(
      controller: _tabs,
      onTap: _onTab,
      dividerColor: Colors.transparent,
      tabs: const [
        Tab(text: 'Details'),
        Tab(text: 'Episodes'),
      ],
    );

    final Widget page = _tabs.index == 1
        ? SeriesEpisodesTab(
            item: item,
            tabBar: tabBar,
            visit: _episodesVisit,
            seasonInfos: loaded?.seasons ?? const [],
            episodes: eps,
            // For the spinner or the error of a series that is not saved yet.
            draftState: item.isDraft ? epsState : null,
            onToggle: (episode, watched) => toggleEpisode(
              context,
              ref,
              series: item,
              all: eps,
              episode: episode,
              watched: watched,
            ),
            onLongPress: (episode) => markEpisodeNowOrEarlier(
              context,
              ref,
              series: item,
              all: eps,
              episode: episode,
            ),
          )
        : SeriesDetailsTab(
            item: item,
            tabBar: tabBar,
            info: info,
            episodes: eps,
          );

    return Stack(
      fit: StackFit.expand,
      children: [
        page,
        if (covering) const Positioned.fill(child: LoadingCover()),
      ],
    );
  }
}
