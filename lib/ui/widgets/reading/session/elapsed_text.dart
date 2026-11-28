import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/clock_labels.dart';

/// The time passed since [since], updated every second.
class ElapsedText extends StatefulWidget {
  const ElapsedText({
    super.key,
    required this.since,
    this.style,
    this.compact = false,
  });

  final DateTime since;
  final TextStyle? style;
  final bool compact;

  @override
  State<ElapsedText> createState() => _ElapsedTextState();
}

class _ElapsedTextState extends State<ElapsedText> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final elapsed = DateTime.now().difference(widget.since);
    return Text(
      elapsedLabel(
        elapsed.isNegative ? Duration.zero : elapsed,
        compact: widget.compact,
      ),
      style: widget.style,
    );
  }
}
