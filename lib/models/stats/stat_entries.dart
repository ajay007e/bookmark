import '../enums.dart';

typedef WatchStats = ({int minutes, int movies, int episodes, int books});

/// One counted watch or read, with the details the statistics need.
class StatEntry {
  const StatEntry({
    required this.type,
    required this.itemId,
    required this.title,
    required this.genres,
    required this.author,
    required this.pageCount,
    required this.watchedAt,
    required this.minutes,
  });

  final MediaType type;
  final int itemId;
  final String title;
  final List<String> genres;
  final String? author;
  final int? pageCount;
  final DateTime watchedAt;
  final int minutes;
}

/// One reading log entry.
class ReadEntry {
  const ReadEntry({
    required this.readAt,
    required this.pages,
    required this.minutes,
  });

  final DateTime readAt;
  final int? pages;
  final int minutes;
}
