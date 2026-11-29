import 'watch_action.dart';

/// One row of the item menu. [note] explains why a row is disabled.
class MenuEntry {
  const MenuEntry(this.action, {this.enabled = true, this.note});

  final WatchAction action;
  final bool enabled;
  final String? note;
}
