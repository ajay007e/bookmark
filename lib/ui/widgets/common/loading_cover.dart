import 'package:flutter/material.dart';

/// An almost solid layer with a spinner, which blocks taps on what is under it.
class LoadingCover extends StatelessWidget {
  const LoadingCover({super.key});

  @override
  Widget build(BuildContext context) => AbsorbPointer(
    child: ColoredBox(
      color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.92),
      child: const Center(child: CircularProgressIndicator()),
    ),
  );
}
