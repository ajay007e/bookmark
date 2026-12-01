import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/time.dart';
import '../../data/database/app_database.dart';
import '../../models/reading/pending_update.dart';
import '../../models/reading/reading_session.dart';
import '../../models/reading/reading_session_state.dart';
import '../../services/notifications/check_in_notification.dart';
import '../../services/notifications/session_notification.dart';
import '../../services/preferences/reading_session_store.dart';
import '../core/database_provider.dart';
import '../settings/reading_settings_provider.dart';

final readingSessionProvider =
    NotifierProvider<ReadingSessionNotifier, ReadingSessionState>(
      ReadingSessionNotifier.new,
    );

/// Starts, confirms and stops reading sessions.
class ReadingSessionNotifier extends Notifier<ReadingSessionState> {
  Timer? _timer;

  @override
  ReadingSessionState build() {
    final lifecycle = AppLifecycleListener(onResume: _resync);
    ref.onDispose(() {
      _stopTimer();
      lifecycle.dispose();
    });
    _load();
    return const ReadingSessionState();
  }

  Future<void> _load() async {
    final saved = await loadReadingSession();
    final pending = await loadPendingUpdate();
    state = ReadingSessionState(session: saved, pending: pending);
    if (saved == null) return;
    await _resync();
  }

  /// Puts the notifications back and catches up on a missed check-in.
  Future<void> _resync() async {
    final s = state.session;
    if (s != null) {
      await _showTimer(s);
      await _scheduleNextCheckIn(s);
    }
    await _check();
  }

  Future<void> _showTimer(ReadingSession s) => showSessionNotification(
    itemId: s.itemId,
    title: s.title,
    startedAt: s.startedAt,
  );

  Future<void> _scheduleNextCheckIn(ReadingSession s) =>
      scheduleCheckIn(title: s.title, at: s.checkInAt, deadline: s.deadline);

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  /// Sets the in-app timer for the next check-in or deadline.
  void _arm() {
    _stopTimer();
    final s = state.session;
    if (s == null) return;
    final target = state.checkInDue ? s.deadline : s.checkInAt;
    var wait = target.difference(DateTime.now());
    if (wait < const Duration(milliseconds: 200)) {
      wait = const Duration(milliseconds: 200);
    }
    _timer = Timer(wait, _check);
  }

  Future<bool> _stillReading(int itemId) async {
    final item = await ref.read(databaseProvider).watchItem(itemId).first;
    return item != null && item.status == Status.inProgress;
  }

  Future<void> _check() async {
    final s = state.session;
    if (s == null) return;
    final now = DateTime.now();

    if (!now.isBefore(s.deadline)) {
      await autoStop();
      return;
    }

    if (!now.isBefore(s.checkInAt) && !state.checkInDue) {
      debugPrint(
        '[Session] check-in due ${now.difference(s.checkInAt).inMilliseconds} ms '
        'after its scheduled time',
      );
      final reading = await _stillReading(s.itemId);
      final current = state.session;
      if (current == null || current.itemId != s.itemId) return;
      if (!reading) {
        await end();
        return;
      }
      state = ReadingSessionState(
        session: current,
        checkInDue: true,
        pending: state.pending,
      );
    }
    _arm();
  }

  Future<void> start(MediaItem item) async {
    final settings = await ref.read(readingSettingsProvider.future);
    final now = DateTime.now();
    final s = ReadingSession(
      itemId: item.id,
      title: item.title,
      startedAt: now,
      lastConfirmedAt: now,
      checkInEvery: Duration(minutes: settings.checkInMinutes),
      answerWithin: Duration(seconds: settings.answerSeconds),
    );
    state = ReadingSessionState(session: s, pending: state.pending);
    await saveReadingSession(s);
    _arm();
    await _showTimer(s);
    await _scheduleNextCheckIn(s);
  }

  /// "Still reading": counts the time up to now.
  Future<void> confirm() async {
    final s = state.session;
    if (s == null) return;
    final next = s.confirmedAt(DateTime.now());
    state = ReadingSessionState(session: next, pending: state.pending);
    await saveReadingSession(next);
    _arm();
    await _scheduleNextCheckIn(next);
  }

  /// No answer in time: stops, counting up to the last confirmation.
  Future<void> autoStop() async {
    final s = state.session;
    if (s == null) return;
    final pending = PendingUpdate(
      itemId: s.itemId,
      title: s.title,
      minutes: minutesBetween(s.startedAt, s.lastConfirmedAt),
      endedAt: s.lastConfirmedAt,
    );
    _stopTimer();
    state = ReadingSessionState(pending: pending);
    await removeReadingSession();
    await savePendingUpdate(pending);
    await cancelSessionNotification();
    await cancelCheckInAlert();
  }

  Future<void> clearPending() async {
    state = ReadingSessionState(
      session: state.session,
      checkInDue: state.checkInDue,
    );
    await removePendingUpdate();
  }

  /// Ends the session without keeping an update to save.
  Future<void> end() async {
    _stopTimer();
    state = ReadingSessionState(pending: state.pending);
    await removeReadingSession();
    await cancelSessionNotification();
    await cancelCheckIn();
  }
}
