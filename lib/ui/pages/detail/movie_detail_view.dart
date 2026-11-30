import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/text.dart';
import '../../../data/database/app_database.dart';
import '../../../models/detail/cast_member.dart';
import '../../../models/detail/movie_info.dart';
import '../../../models/search_result.dart';
import '../../../providers/detail/movie_providers.dart';
import '../../actions/detail/meta_actions.dart';
import '../../widgets/detail/cast_section.dart';
import '../../widgets/detail/detail_scaffold.dart';
import '../../widgets/detail/load_note.dart';
import '../../widgets/detail/movie/movie_credits.dart';
import '../../widgets/detail/movie/movie_meta_block.dart';
import '../../widgets/detail/similar_section.dart';
import '../../widgets/detail/tag_chips.dart';
import '../../widgets/detail/tagline.dart';
import '../../widgets/detail/text_section.dart';
import '../../widgets/detail/title_row.dart';
import '../../widgets/tracking/watch_tick.dart';

class MovieDetailView extends ConsumerWidget {
  const MovieDetailView({super.key, required this.item});

  final MediaItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final info = ref.watch(movieInfoProvider(item.externalId));
    final loaded = info.maybeWhen<MovieInfo?>(
      data: (i) => i,
      orElse: () => null,
    );

    ref.listen<AsyncValue<MovieInfo>>(
      movieInfoProvider(item.externalId),
      (_, next) => saveMovieRuntime(ref, item, next),
    );

    final tagline = loaded?.tagline;
    final directors = loaded?.directors ?? const <String>[];
    final writers = loaded?.writers ?? const <String>[];
    final cast = loaded?.cast ?? const <CastMember>[];
    final similar = loaded?.similar ?? const <SearchResult>[];
    final genres = genreTags(item.genres);
    final overview = item.overview;

    return DetailScaffold(
      item: item,
      children: [
        TitleRow(
          title: item.title,
          year: item.year,
          trailing: WatchTick(item: item),
        ),
        const SizedBox(height: 12),
        MovieMetaBlock(info: loaded, savedRuntime: item.runtime),
        if (genres.isNotEmpty) ...[
          const SizedBox(height: 16),
          TagChips(genres),
        ],
        // WatchNowSection(options: loaded?.watch),
        if (tagline != null) Tagline(tagline),
        if (overview != null && overview.isNotEmpty)
          TextSection(title: 'Overview', body: overview),
        LoadNote(state: info, what: 'cast and ratings'),
        if (directors.isNotEmpty || writers.isNotEmpty)
          MovieCredits(directors: directors, writers: writers),
        if (cast.isNotEmpty) CastSection(cast: cast),
        if (similar.isNotEmpty)
          SimilarSection(type: MediaType.movie, items: similar),
      ],
    );
  }
}
