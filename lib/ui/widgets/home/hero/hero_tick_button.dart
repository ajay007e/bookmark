import 'package:flutter/material.dart';

/// The white tick button on a carousel card.
class HeroTickButton extends StatelessWidget {
  const HeroTickButton({
    super.key,
    required this.tooltip,
    required this.onPressed,
  });

  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton.filled(
    tooltip: tooltip,
    style: IconButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
    ),
    icon: const Icon(Icons.check),
    onPressed: onPressed,
  );
}
