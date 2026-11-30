import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/text.dart';
import '../../../data/database/app_database.dart';
import '../../../models/detail/cast_member.dart';
import '../../../models/detail/series_info.dart';
import '../../../models/search_result.dart';
import '../../widgets/detail/cast_section.dart';
import '../../widgets/detail/credit_block.dart';
import '../../widgets/detail/detail_scaffold.dart';
import '../../widgets/detail/load_note.dart';
import '../../widgets/detail/series/series_meta_block.dart';
import '../../widgets/detail/similar_section.dart';
import '../../widgets/detail/tag_chips.dart';
import '../../widgets/detail/tagline.dart';
import '../../widgets/detail/text_section.dart';
import '../../widgets/detail/title_row.dart';
import '../../widgets/tracking/watch_tick.dart';

/// The Details tab of a series page.
class SeriesDetailsTab extends StatelessWidget {
  const SeriesDetailsTab({
    super.key,
    required this.item,
    required this.tabBar,
    required this.info,
    required this.episodes,
  });

  final MediaItem item;
  final PreferredSizeWidget tabBar;
  final AsyncValue<SeriesInfo> info;
  final List<Episode> episodes;

  @override
  Widget build(BuildContext context) {
    final loaded = info.maybeWhen<SeriesInfo?>(
      data: (i) => i,
      orElse: () => null,
    );
    final tagline = loaded?.tagline;
    final creators = loaded?.creators ?? const <String>[];
    final cast = loaded?.cast ?? const <CastMember>[];
    final similar = loaded?.similar ?? const <SearchResult>[];
    final genres = genreTags(item.genres);
    final overview = item.overview;

    return DetailScaffold(
      item: item,
      bottom: tabBar,
      children: [
        TitleRow(
          title: item.title,
          year: item.year,
          trailing: WatchTick(item: item, episodes: episodes),
        ),
        const SizedBox(height: 12),
        SeriesMetaBlock(info: loaded),
        if (genres.isNotEmpty) ...[
          const SizedBox(height: 16),
          TagChips(genres),
        ],
        // WatchNowSection(options: loaded?.watch),
        if (tagline != null) Tagline(tagline),
        if (overview != null && overview.isNotEmpty)
          TextSection(title: 'Overview', body: overview),
        LoadNote(state: info, what: 'cast and ratings'),
        if (creators.isNotEmpty) ...[
          const SizedBox(height: 20),
          CreditBlock(
            label: creators.length == 1 ? 'Creator' : 'Creators',
            names: creators,
          ),
        ],
        if (cast.isNotEmpty) CastSection(cast: cast),
        if (similar.isNotEmpty)
          SimilarSection(type: MediaType.series, items: similar),
      ],
    );
  }
}
