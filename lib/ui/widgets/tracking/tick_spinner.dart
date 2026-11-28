import 'package:flutter/material.dart';

/// Takes the tick's place while an item is being saved.
class TickSpinner extends StatelessWidget {
  const TickSpinner({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox(
    width: 40,
    height: 40,
    child: Padding(
      padding: EdgeInsets.all(9),
      child: CircularProgressIndicator(strokeWidth: 2.5),
    ),
  );
}
