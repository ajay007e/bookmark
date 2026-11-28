import 'package:flutter/material.dart';

/// A small star that fades in and out.
class Sparkle extends StatelessWidget {
  const Sparkle({
    super.key,
    required this.size,
    required this.color,
    required this.opacity,
  });

  final double size;
  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: opacity,
    child: Icon(Icons.auto_awesome, size: size, color: color),
  );
}
