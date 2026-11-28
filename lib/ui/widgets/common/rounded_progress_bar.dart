import 'package:flutter/material.dart';

/// A progress bar with rounded ends. [value] runs from 0 to 1.
class RoundedProgressBar extends StatelessWidget {
  const RoundedProgressBar({
    super.key,
    required this.value,
    required this.height,
  });

  final double value;
  final double height;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(4),
    child: LinearProgressIndicator(minHeight: height, value: value),
  );
}
