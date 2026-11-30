import 'package:flutter/material.dart';

/// The coloured dot in front of a chart label.
class LegendDot extends StatelessWidget {
  const LegendDot({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: 10,
    height: 10,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
