import 'package:flutter/material.dart';

/// The large white title on a carousel card.
class HeroTitle extends StatelessWidget {
  const HeroTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) => Text(
    title,
    maxLines: 3,
    overflow: TextOverflow.ellipsis,
    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  );
}
