import 'package:flutter/material.dart';

import '../../../../models/watch/watch_action.dart';

/// The icon of an action in the item menu.
IconData actionIcon(WatchAction a) => switch (a) {
  WatchAction.addToWant => Icons.bookmark_add_outlined,
  WatchAction.watching => Icons.play_circle_outline,
  WatchAction.watchedNow => Icons.check_circle_outline,
  WatchAction.watchedEarlier => Icons.history,
  WatchAction.backToWant => Icons.bookmark_add_outlined,
  WatchAction.unwatched => Icons.undo,
  WatchAction.updateProgress => Icons.trending_up,
  WatchAction.didNotComplete => Icons.block,
  WatchAction.addToList => Icons.playlist_add,
  WatchAction.remove => Icons.delete_outline,
};
