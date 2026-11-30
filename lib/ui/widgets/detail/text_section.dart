import 'package:flutter/material.dart';

/// A heading with a paragraph under it.
class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: text.titleMedium),
          const SizedBox(height: 8),
          Text(body, style: text.bodyLarge),
        ],
      ),
    );
  }
}
