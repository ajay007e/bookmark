import 'dart:async';

import 'package:flutter/material.dart';

/// Decides when a series page shows its full-page spinner while an unsaved
/// series is being saved. The spinner stays from the tap until the saved
/// episodes are ready.
///
/// A mixin adds these fields and methods to a State class.
mixin DraftCoverMixin<T extends StatefulWidget> on State<T> {
  static const _minCover = Duration(milliseconds: 500);

  bool _covering = false;
  bool _finishScheduled = false;
  DateTime? _coverStart;
  Timer? _safety;

  /// true while the spinner should cover the page.
  bool get covering => _covering;

  /// true while the series on this page is not saved yet.
  bool get isDraftSeries;

  /// Starts the spinner. Call it inside setState, or before a rebuild.
  void cover() {
    _covering = true;
    _finishScheduled = false;
    _coverStart = DateTime.now();
    _safety?.cancel();
    // Last-resort safety net, so the spinner can never get stuck.
    _safety = Timer(const Duration(seconds: 10), _uncover);
  }

  void _uncover() {
    _safety?.cancel();
    _safety = null;
    _finishScheduled = false;
    if (mounted && _covering) setState(() => _covering = false);
  }

  /// Call from build. Removes the spinner once the saved episodes are ready
  /// (after a short minimum time, so it does not flash).
  void scheduleUncover({required bool saving, required bool episodesReady}) {
    if (!_covering || saving || _finishScheduled) return;

    if (!isDraftSeries && episodesReady) {
      _finishScheduled = true;
      final left = _minCover - DateTime.now().difference(_coverStart!);
      Future.delayed(left.isNegative ? Duration.zero : left, _uncover);
    } else if (isDraftSeries) {
      // Saving ended but the series is still not in the library: it failed
      // or was cancelled. Give the switch a moment, then remove the spinner.
      _finishScheduled = true;
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (!mounted) return;
        if (isDraftSeries) {
          _uncover();
        } else {
          setState(() => _finishScheduled = false); // re-check in build
        }
      });
    }
  }

  @override
  void dispose() {
    _safety?.cancel();
    super.dispose();
  }
}
