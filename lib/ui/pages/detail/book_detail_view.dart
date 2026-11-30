import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/text.dart';
import '../../../data/database/app_database.dart';
import '../../../models/detail/book_info.dart';
import '../../../models/search_result.dart';
import '../../../providers/detail/book_providers.dart';
import '../../actions/reading/drop_actions.dart';
import '../../widgets/detail/book/book_meta_block.dart';
import '../../widgets/detail/book/book_title_row.dart';
import '../../widgets/detail/detail_scaffold.dart';
import '../../widgets/detail/load_note.dart';
import '../../widgets/detail/similar_section.dart';
import '../../widgets/detail/tag_chips.dart';
import '../../widgets/detail/text_section.dart';
import '../../widgets/reading/drop/dropped_card.dart';

class BookDetailView extends ConsumerWidget {
  const BookDetailView({super.key, required this.item});

  final MediaItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final info = ref.watch(bookInfoProvider(item.externalId));
    final loaded = info.maybeWhen<BookInfo?>(
      data: (i) => i,
      orElse: () => null,
    );
    final similar = ref
        .watch(
          bookSimilarProvider((
            key: item.externalId,
            title: item.title,
            author: item.author,
          )),
        )
        .maybeWhen<List<SearchResult>>(
          data: (l) => l,
          orElse: () => const [],
        );

    final subjects = (loaded != null && loaded.subjects.isNotEmpty)
        ? loaded.subjects
        : genreTags(item.genres);
    final description = loaded?.description ?? item.overview;
    final author = item.author;

    return DetailScaffold(
      item: item,
      children: [
        BookTitleRow(item: item),
        if (author != null && author.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text('by $author', style: text.titleMedium),
          ),
        const SizedBox(height: 12),
        BookMetaBlock(info: loaded, savedPages: item.pageCount),
        if (item.status == Status.dropped) ...[
          const SizedBox(height: 16),
          DroppedCard(
            reason: item.dropReason,
            page: item.droppedAtPage,
            onEdit: () => editDrop(context, ref, item),
          ),
        ],
        if (subjects.isNotEmpty) ...[
          const SizedBox(height: 16),
          TagChips(subjects),
        ],
        if (description != null && description.isNotEmpty)
          TextSection(title: 'About this book', body: description),
        LoadNote(state: info, what: 'book details'),
        if (similar.isNotEmpty)
          SimilarSection(type: MediaType.book, items: similar),
      ],
    );
  }
}
