import 'package:flutter/material.dart';

/// The small progress ring around a label. It is filled while a session runs.
class SessionRing extends StatelessWidget {
  const SessionRing({
    super.key,
    required this.fraction,
    required this.running,
    required this.child,
  });

  final double fraction; // reading progress from 0 to 1
  final bool running;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: 40,
      height: 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (running)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: scheme.primary,
                ),
              ),
            ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: CircularProgressIndicator(
                value: fraction,
                strokeWidth: 3,
                backgroundColor: running
                    ? scheme.onPrimary.withValues(alpha: 0.3)
                    : scheme.outlineVariant,
                color: running ? scheme.onPrimary : scheme.primary,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
