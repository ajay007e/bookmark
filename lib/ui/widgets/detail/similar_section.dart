import 'package:flutter/material.dart';

import '../../../data/database/app_database.dart';
import '../../../models/search_result.dart';
import 'section_divider.dart';
import 'similar_row.dart';

/// A divider and the "You may also like" row.
class SimilarSection extends StatelessWidget {
  const SimilarSection({super.key, required this.type, required this.items});

  final MediaType type;
  final List<SearchResult> items;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SectionDivider(bottom: 0),
      SimilarRow(type: type, items: items),
    ],
  );
}
