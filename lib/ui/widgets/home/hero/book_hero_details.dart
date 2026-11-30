import 'package:flutter/material.dart';

import '../../../../data/database/app_database.dart';
import '../../common/rounded_progress_bar.dart';
import '../../reading/session/hero_session_button.dart';
import 'hero_tick_button.dart';
import 'hero_title.dart';

/// Book title with its buttons, reading progress and the session button.
class BookHeroDetails extends StatelessWidget {
  const BookHeroDetails({
    super.key,
    required this.item,
    required this.onUpdate,
    required this.onRead,
  });

  final MediaItem item;
  final VoidCallback onUpdate;
  final VoidCallback onRead;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final pages = item.unit == ProgressUnit.pages;
    final label = pages
        ? 'Page ${item.currentPage}/${item.pageCount}'
        : '${item.currentPage}%';

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(child: HeroTitle(item.title)),
            const SizedBox(width: 12),
            IconButton.filled(
              tooltip: 'Update progress',
              style: IconButton.styleFrom(
                backgroundColor: Colors.white24,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.trending_up),
              onPressed: onUpdate,
            ),
            const SizedBox(width: 8),
            HeroTickButton(tooltip: 'Mark as read', onPressed: onRead),
          ],
        ),
        const SizedBox(height: 12),
        RoundedProgressBar(
          height: 6,
          value: item.progressFraction,
          backgroundColor: Colors.white24,
          color: Colors.white,
        ),
        Row(
          children: [
            Text(
              label,
              style: text.bodyMedium?.copyWith(color: Colors.white70),
            ),
            const Spacer(),
            HeroSessionButton(item: item),
          ],
        ),
      ],
    );
  }
}
