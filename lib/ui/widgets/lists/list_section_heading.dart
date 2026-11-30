import 'package:flutter/material.dart';

/// A heading on the Lists segment.
class ListSectionHeading extends StatelessWidget {
  const ListSectionHeading(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Text(title, style: Theme.of(context).textTheme.titleMedium),
  );
}
