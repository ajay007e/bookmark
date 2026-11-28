import 'dart:convert';

/// A finished session whose reading progress has not been saved yet.
class PendingUpdate {
  const PendingUpdate({
    required this.itemId,
    required this.title,
    required this.minutes,
    this.endedAt,
  });

  final int itemId;
  final String title;
  final int minutes;
  final DateTime? endedAt;

  String encode() => jsonEncode({
    'itemId': itemId,
    'title': title,
    'minutes': minutes,
    'endedAt': endedAt?.millisecondsSinceEpoch,
  });

  /// Null when nothing was saved or it can't be read.
  static PendingUpdate? decode(String? raw) {
    if (raw == null) return null;
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      final ended = m['endedAt'] as int?;
      return PendingUpdate(
        itemId: m['itemId'] as int,
        title: m['title'] as String,
        minutes: m['minutes'] as int,
        endedAt: ended == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(ended),
      );
    } catch (_) {
      return null;
    }
  }
}
