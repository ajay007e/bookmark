import 'package:flutter/material.dart';

/// Three book spines standing side by side.
class BookStack extends StatelessWidget {
  const BookStack({super.key, required this.size});

  /// The size of the whole illustration. The books scale with it.
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _spine(size * 0.36, scheme.primary),
        _spine(size * 0.45, scheme.tertiary),
        _spine(size * 0.31, scheme.secondary),
      ],
    );
  }

  Widget _spine(double height, Color color) => Container(
    width: size * 0.1,
    height: height,
    margin: EdgeInsets.only(right: size * 0.025),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(size * 0.02),
    ),
  );
}
