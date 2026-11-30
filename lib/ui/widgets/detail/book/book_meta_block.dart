import 'package:flutter/material.dart';

import '../../../../models/detail/book_info.dart';
import '../meta_block.dart';

/// A book's rating, page count, language and publisher.
class BookMetaBlock extends StatelessWidget {
  const BookMetaBlock({super.key, this.info, this.savedPages});

  final BookInfo? info; // from Open Library, null while loading or offline
  final int? savedPages; // from the database

  @override
  Widget build(BuildContext context) {
    final average = info?.ratingAverage;
    final hasScore =
        average != null && average > 0 && (info?.ratingCount ?? 0) > 0;

    final pages = savedPages ?? info?.pages;
    final language = info?.language;
    final publisher = info?.publisher;
    final line = [
      if (pages != null && pages > 0) '$pages pages',
      ?language,
      ?publisher,
    ].join(' · ');

    return MetaBlock(
      score: hasScore ? average : null,
      outOf: 5,
      lines: [line],
    );
  }
}
