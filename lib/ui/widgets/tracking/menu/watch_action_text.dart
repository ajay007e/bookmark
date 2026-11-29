import '../../../../data/database/app_database.dart';
import '../../../../models/labels.dart';
import '../../../../models/watch/watch_action.dart';
import '../../../../providers/draft/draft_item.dart';

/// The name of an action, worded for the kind of item.
String actionLabel(MediaItem item, WatchAction a) {
  final book = item.type == MediaType.book;
  final series = item.type == MediaType.series;
  final done = item.status == Status.done && !item.isDraft;
  switch (a) {
    case WatchAction.addToWant:
      return statusLabel(item.type, Status.want);
    case WatchAction.watching:
      if (!book) return 'Watching';
      return done ? 'Reading again' : 'Reading';
    case WatchAction.watchedNow:
      if (series) return 'Mark aired episodes watched now';
      if (book) return done ? 'Read again now' : 'Read now';
      return done ? 'Watched again now' : 'Watched now';
    case WatchAction.watchedEarlier:
      if (series) return 'Mark aired episodes watched earlier';
      return book ? 'Read earlier' : 'Watched earlier';
    case WatchAction.backToWant:
      return book ? 'Back to Want to read' : 'Back to Want to watch';
    case WatchAction.unwatched:
      return 'Mark all episodes unwatched';
    case WatchAction.updateProgress:
      return 'Update progress';
    case WatchAction.didNotComplete:
      return 'Did not complete';
    case WatchAction.addToList:
      return 'Add to list';
    case WatchAction.remove:
      return 'Remove from Bookmark';
  }
}

/// A line under the name saying whether the action counts in the stats.
String? actionHint(MediaItem item, WatchAction a) {
  final book = item.type == MediaType.book;
  switch (a) {
    case WatchAction.watchedNow:
      return book
          ? 'Counts in your reading stats'
          : 'Counts in your watch time';
    case WatchAction.watchedEarlier:
      return book
          ? 'Not counted in your reading stats'
          : 'Not counted in your watch time';
    default:
      return null;
  }
}
