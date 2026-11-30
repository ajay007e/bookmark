import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import '../../../../providers/draft/draft_item.dart';
import '../../reading/session/session_button.dart';
import '../../tracking/watch_tick.dart';
import '../title_row.dart';

/// Title and year of a book with its tick. A book you are reading also gets
/// the session button.
class BookTitleRow extends StatelessWidget {
  const BookTitleRow({super.key, required this.item});

  final MediaItem item;

  @override
  Widget build(BuildContext context) {
    final reading = !item.isDraft && item.status == Status.inProgress;

    return TitleRow(
      title: item.title,
      year: item.year,
      trailingWidth: reading ? 88 : 40,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (reading) ...[
            SessionButton(item: item),
            const SizedBox(width: 8),
          ],
          WatchTick(item: item),
        ],
      ),
    );
  }
}
