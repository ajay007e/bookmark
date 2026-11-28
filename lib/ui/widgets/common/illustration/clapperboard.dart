import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A slightly tilted film square.
class Clapperboard extends StatelessWidget {
  const Clapperboard({super.key, required this.size});

  /// The size of the whole illustration. The square scales with it.
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Transform.rotate(
      angle: 6 * math.pi / 180,
      child: Container(
        width: size * 0.3,
        height: size * 0.3,
        decoration: BoxDecoration(
          color: scheme.secondaryContainer,
          borderRadius: BorderRadius.circular(size * 0.05),
          border: Border.all(color: scheme.secondary, width: 2),
        ),
        child: Icon(
          Icons.movie_outlined,
          size: size * 0.16,
          color: scheme.onSecondaryContainer,
        ),
      ),
    );
  }
}
