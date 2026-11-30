import 'enums.dart';

/// The text shown for a status, which differs between books and screen titles.
String statusLabel(MediaType type, Status status) {
  final book = type == MediaType.book;
  return switch (status) {
    Status.want => book ? 'Want to read' : 'Want to watch',
    Status.inProgress => book ? 'Reading' : 'Watching',
    Status.done => book ? 'Read' : 'Watched',
    Status.dropped => 'Did not complete',
  };
}

/// The plural name of a type, for headings and chips.
String typeLabel(MediaType type) => switch (type) {
  MediaType.movie => 'Movies',
  MediaType.series => 'Series',
  MediaType.book => 'Books',
};
