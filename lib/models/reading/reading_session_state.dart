import 'pending_update.dart';
import 'reading_session.dart';

/// What the app knows about reading sessions right now.
class ReadingSessionState {
  const ReadingSessionState({
    this.session,
    this.checkInDue = false,
    this.pending,
  });

  final ReadingSession? session;
  final bool checkInDue;
  final PendingUpdate? pending;
}
