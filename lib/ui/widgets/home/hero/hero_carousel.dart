import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import 'hero_card.dart';

/// Large cards that swipe sideways, one per item.
class HeroCarousel extends StatefulWidget {
  const HeroCarousel({super.key, required this.items, required this.height});

  final List<MediaItem> items;
  final double height;

  @override
  State<HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<HeroCarousel> {
  final _controller = PageController(viewportFraction: 0.92);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: PageView.builder(
        controller: _controller,
        itemCount: widget.items.length,
        itemBuilder: (_, i) => HeroCard(item: widget.items[i]),
      ),
    );
  }
}
