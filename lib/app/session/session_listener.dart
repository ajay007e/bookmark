import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/reading/reading_session_state.dart';
import 'check_in_prompt.dart';
import 'pending_update_prompt.dart';

/// Shows the right prompt when the reading session changes.
void onSessionChanged(
  WidgetRef ref,
  ReadingSessionState? previous,
  ReadingSessionState next,
) {
  final newCheckIn =
      next.checkInDue &&
      !(previous?.checkInDue ?? false) &&
      next.session != null;
  if (newCheckIn && !isCheckInOpen) {
    runCheckIn(ref, next.session!);
  } else if (next.pending != null && !isCheckInOpen) {
    showPendingUpdate(ref);
  }
}
