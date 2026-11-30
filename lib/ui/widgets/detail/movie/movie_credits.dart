import 'package:flutter/material.dart';

import '../credit_block.dart';

/// Directors and writers side by side.
class MovieCredits extends StatelessWidget {
  const MovieCredits({
    super.key,
    required this.directors,
    required this.writers,
  });

  final List<String> directors;
  final List<String> writers;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (directors.isNotEmpty)
            Expanded(
              child: CreditBlock(
                label: directors.length == 1 ? 'Director' : 'Directors',
                names: directors,
              ),
            ),
          if (writers.isNotEmpty)
            Expanded(
              child: CreditBlock(
                label: writers.length == 1 ? 'Writer' : 'Writers',
                names: writers,
              ),
            ),
        ],
      ),
    );
  }
}
