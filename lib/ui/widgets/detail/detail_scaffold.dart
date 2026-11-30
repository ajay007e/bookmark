import 'package:flutter/material.dart';

import '../../../data/database/app_database.dart';
import 'detail_header.dart';

/// The layout of a detail page: the poster header, then [children] in a
/// scrolling column.
class DetailScaffold extends StatelessWidget {
  const DetailScaffold({
    super.key,
    required this.item,
    this.bottom,
    required this.children,
  });

  final MediaItem item;

  /// Shown under the poster (the series page puts its tab bar here).
  final PreferredSizeWidget? bottom;

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          DetailHeader(item: item, bottom: bottom),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                24 + MediaQuery.paddingOf(context).bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: children,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
