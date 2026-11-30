import 'package:flutter/material.dart';

import '../../../data/database/app_database.dart';
import 'list_card.dart';
import 'new_list_card.dart';

/// Your custom lists, two in a row. "New list" is always the first card.
class ListGrid extends StatelessWidget {
  const ListGrid({super.key, required this.lists, required this.onNew});

  final List<({UserList list, int count})> lists;
  final VoidCallback onNew;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // the page scrolls, not the grid
      padding: const EdgeInsets.symmetric(horizontal: 16),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 12,
      childAspectRatio: 0.8,
      children: [
        NewListCard(onTap: onNew),
        for (final e in lists) ListCard(list: e.list, count: e.count),
      ],
    );
  }
}
