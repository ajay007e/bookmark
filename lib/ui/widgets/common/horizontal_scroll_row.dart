import 'package:flutter/material.dart';

/// A sideways-scrolling row with a gap between items. It is only as tall as its
/// content, so there is no empty space under it.
class HorizontalScrollRow extends StatelessWidget {
  const HorizontalScrollRow({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(width: 12),
            children[i],
          ],
        ],
      ),
    );
  }
}
