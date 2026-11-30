import 'package:flutter/material.dart';

/// A progress bar with rounded ends. [value] runs from 0 to 1. The theme
/// colours are used unless [color] or [backgroundColor] are given.
class RoundedProgressBar extends StatelessWidget {
  const RoundedProgressBar({
    super.key,
    required this.value,
    required this.height,
    this.color,
    this.backgroundColor,
  });

  final double value;
  final double height;
  final Color? color;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(4),
    child: LinearProgressIndicator(
      minHeight: height,
      value: value,
      color: color,
      backgroundColor: backgroundColor,
    ),
  );
}
