import 'package:flutter/material.dart';

import '../../../data/database/app_database.dart';
import '../common/buttons/round_back_button.dart';
import '../common/poster/poster_image.dart';
import '../tracking/item_menu_button.dart';

/// Collapsing poster header used at the top of every detail page.
class DetailHeader extends StatelessWidget {
  const DetailHeader({super.key, required this.item, this.bottom});

  final MediaItem item;

  /// Shown under the poster (the series page puts its tab bar here).
  final PreferredSizeWidget? bottom;

  @override
  Widget build(BuildContext context) {
    final background = Theme.of(context).scaffoldBackgroundColor;

    return SliverAppBar(
      pinned: true,
      expandedHeight: MediaQuery.sizeOf(context).height * 0.6,
      automaticallyImplyLeading: false,
      leading: const RoundBackButton(),
      actions: [ItemMenuButton(item: item)],
      bottom: bottom,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            PosterImage.fromItem(item, hd: true),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, background],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
