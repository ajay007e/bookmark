import 'package:flutter/material.dart';

/// The slogan of a movie or series, in italics.
class Tagline extends StatelessWidget {
  const Tagline(this.tagline, {super.key});

  final String tagline;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 20),
    child: Text(
      tagline,
      style: Theme.of(
        context,
      ).textTheme.bodyLarge?.copyWith(fontStyle: FontStyle.italic),
    ),
  );
}
