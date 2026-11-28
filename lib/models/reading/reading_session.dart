import 'dart:convert';

import '../reading_settings.dart';

/// A running reading session.
class ReadingSession {
  const ReadingSession({
    required this.itemId,
    required this.title,
    required this.startedAt,
    required this.lastConfirmedAt,
    this.checkInEvery = const Duration(
      minutes: ReadingSettings.defaultCheckInMinutes,
    ),
    this.answerWithin = const Duration(
      minutes: ReadingSettings.defaultAnswerMinutes,
    ),
  });

  final int itemId;
  final String title;
  final DateTime startedAt;
  final DateTime lastConfirmedAt;
  final Duration checkInEvery;
  final Duration answerWithin;

  DateTime get checkInAt => lastConfirmedAt.add(checkInEvery);
  DateTime get deadline => checkInAt.add(answerWithin);

  ReadingSession confirmedAt(DateTime time) => ReadingSession(
    itemId: itemId,
    title: title,
    startedAt: startedAt,
    lastConfirmedAt: time,
    checkInEvery: checkInEvery,
    answerWithin: answerWithin,
  );

  String encode() => jsonEncode({
    'itemId': itemId,
    'title': title,
    'startedAt': startedAt.millisecondsSinceEpoch,
    'lastConfirmedAt': lastConfirmedAt.millisecondsSinceEpoch,
    'checkInMinutes': checkInEvery.inMinutes,
    'answerMinutes': answerWithin.inMinutes,
  });

  /// Null when nothing was saved or it can't be read.
  static ReadingSession? decode(String? raw) {
    if (raw == null) return null;
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      return ReadingSession(
        itemId: m['itemId'] as int,
        title: m['title'] as String,
        startedAt: DateTime.fromMillisecondsSinceEpoch(m['startedAt'] as int),
        lastConfirmedAt: DateTime.fromMillisecondsSinceEpoch(
          m['lastConfirmedAt'] as int,
        ),
        checkInEvery: Duration(
          minutes:
              (m['checkInMinutes'] as int?) ??
              ReadingSettings.defaultCheckInMinutes,
        ),
        answerWithin: Duration(
          minutes:
              (m['answerMinutes'] as int?) ??
              ReadingSettings.defaultAnswerMinutes,
        ),
      );
    } catch (_) {
      return null;
    }
  }
}
