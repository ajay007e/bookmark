import '../../../data/database/app_database.dart';
import '../../../data/database/episode_status.dart';
import '../../../models/watch/menu_entry.dart';
import '../../../models/watch/watch_action.dart';
import '../../../providers/draft/draft_item.dart';

/// Which actions the menu of an item shows, and which are greyed out.
List<MenuEntry> menuFor(MediaItem item, List<Episode> episodes) =>
    switch (item.type) {
      MediaType.movie => _movieMenu(item),
      MediaType.book => _bookMenu(item),
      MediaType.series => _seriesMenu(item, episodes),
    };

List<MenuEntry> _movieMenu(MediaItem item) {
  if (item.isDraft) {
    return const [
      MenuEntry(WatchAction.addToWant),
      MenuEntry(WatchAction.watchedEarlier),
      MenuEntry(WatchAction.addToList),
    ];
  }
  if (item.status == Status.done) {
    return const [
      MenuEntry(WatchAction.watchedNow),
      MenuEntry(WatchAction.addToList),
      MenuEntry(WatchAction.remove),
    ];
  }
  return const [
    MenuEntry(
      WatchAction.watching,
      enabled: false,
      note: 'Movies have no Watching status',
    ),
    MenuEntry(WatchAction.watchedNow),
    MenuEntry(WatchAction.watchedEarlier),
    MenuEntry(WatchAction.addToList),
    MenuEntry(WatchAction.remove),
  ];
}

List<MenuEntry> _bookMenu(MediaItem item) {
  if (item.isDraft) {
    return const [
      MenuEntry(WatchAction.addToWant),
      MenuEntry(WatchAction.watching),
      MenuEntry(WatchAction.watchedNow),
      MenuEntry(WatchAction.watchedEarlier),
      MenuEntry(WatchAction.addToList),
    ];
  }
  return switch (item.status) {
    Status.want => const [
      MenuEntry(WatchAction.watching),
      MenuEntry(WatchAction.watchedNow),
      MenuEntry(WatchAction.watchedEarlier),
      MenuEntry(WatchAction.addToList),
      MenuEntry(WatchAction.remove),
    ],
    Status.inProgress => const [
      MenuEntry(WatchAction.watchedNow),
      MenuEntry(WatchAction.updateProgress),
      MenuEntry(WatchAction.didNotComplete),
      MenuEntry(WatchAction.addToList),
      MenuEntry(WatchAction.remove),
    ],
    Status.dropped || Status.done => const [
      MenuEntry(WatchAction.watching),
      MenuEntry(WatchAction.watchedNow),
      MenuEntry(WatchAction.addToList),
      MenuEntry(WatchAction.remove),
    ],
  };
}

List<MenuEntry> _seriesMenu(MediaItem item, List<Episode> episodes) {
  final now = DateTime.now();
  final canMark = episodes.any((e) => !e.watched && e.hasAiredBy(now));
  final started = episodes.any((e) => e.watched);
  final markNote = canMark
      ? null
      : (started ? "You're up to date" : 'Nothing has aired yet');
  return [
    MenuEntry(WatchAction.addToWant, enabled: item.isDraft),
    const MenuEntry(WatchAction.addToList),
    MenuEntry(WatchAction.watchedNow, enabled: canMark, note: markNote),
    MenuEntry(WatchAction.watchedEarlier, enabled: canMark, note: markNote),
    MenuEntry(
      WatchAction.unwatched,
      enabled: started,
      note: started ? null : 'No episode is marked yet',
    ),
    MenuEntry(WatchAction.remove, enabled: !item.isDraft),
  ];
}
