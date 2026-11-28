import 'package:shared_preferences/shared_preferences.dart';

import '../../models/reading/pending_update.dart';
import '../../models/reading/reading_session.dart';

// Saved on the phone, so a session survives closing the app.
const _sessionKey = 'readingSession';
const _pendingKey = 'readingPendingUpdate';

Future<ReadingSession?> loadReadingSession() async =>
    ReadingSession.decode(
      await SharedPreferencesAsync().getString(_sessionKey),
    );

Future<void> saveReadingSession(ReadingSession session) =>
    SharedPreferencesAsync().setString(_sessionKey, session.encode());

Future<void> removeReadingSession() =>
    SharedPreferencesAsync().remove(_sessionKey);

Future<PendingUpdate?> loadPendingUpdate() async =>
    PendingUpdate.decode(await SharedPreferencesAsync().getString(_pendingKey));

Future<void> savePendingUpdate(PendingUpdate update) =>
    SharedPreferencesAsync().setString(_pendingKey, update.encode());

Future<void> removePendingUpdate() =>
    SharedPreferencesAsync().remove(_pendingKey);
