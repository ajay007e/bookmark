import 'package:flutter/material.dart';

/// The small tick on a poster that is already in the library.
class InLibraryBadge extends StatelessWidget {
  const InLibraryBadge({super.key});

  @override
  Widget build(BuildContext context) => const CircleAvatar(
    radius: 11,
    backgroundColor: Colors.black54,
    child: Icon(Icons.check, size: 14, color: Colors.white),
  );
}
