import 'package:flutter/material.dart';

/// Genres or subjects as small chips that wrap onto new lines.
class TagChips extends StatelessWidget {
  const TagChips(this.labels, {super.key});

  final List<String> labels;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 4,
    children: [
      for (final label in labels)
        Chip(label: Text(label), visualDensity: VisualDensity.compact),
    ],
  );
}
