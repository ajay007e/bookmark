String _two(int n) => n.toString().padLeft(2, '0');

/// Time passed, like "05:09" or "1:05:09". Compact shows hours as "1h05".
String elapsedLabel(Duration d, {bool compact = false}) {
  final h = d.inHours;
  final m = _two(d.inMinutes.remainder(60));
  final s = _two(d.inSeconds.remainder(60));
  if (compact && h > 0) return '${h}h$m';
  return h > 0 ? '$h:$m:$s' : '$m:$s';
}

/// Time left, like "1:05".
String countdownLabel(int seconds) => '${seconds ~/ 60}:${_two(seconds % 60)}';
