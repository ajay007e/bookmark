import 'package:flutter/material.dart';

/// Gives a poster its 2:3 shape and rounded corners.
class RoundedPoster extends StatelessWidget {
  const RoundedPoster({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 2 / 3,
    child: ClipRRect(borderRadius: BorderRadius.circular(10), child: child),
  );
}
