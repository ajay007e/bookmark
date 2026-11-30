import 'package:flutter/material.dart';

import '../../../../core/format.dart';
import '../../../../models/detail/movie_info.dart';
import '../meta_block.dart';

/// A movie's rating, certification, length, release date and status.
class MovieMetaBlock extends StatelessWidget {
  const MovieMetaBlock({super.key, this.info, this.savedRuntime});

  final MovieInfo? info; // from TMDB, null while loading or offline
  final int? savedRuntime; // minutes, from the database

  @override
  Widget build(BuildContext context) {
    final runtime = info?.runtime ?? savedRuntime;
    final certification = info?.certification;
    final release = info?.releaseDate;
    final country = info?.releaseCountry;
    final language = info?.language;
    final status = info?.status;
    final score = info?.voteAverage;
    final hasScore = score != null && score > 0 && (info?.voteCount ?? 0) > 0;

    final line1 = [
      ?certification,
      if (runtime != null) formatMinutes(runtime),
    ].join(' · ');
    final line2 = [
      if (release != null)
        (country == null
            ? formatDate(release)
            : '${formatDate(release)} ($country)'),
      ?language,
      ?status,
    ].join(' · ');

    return MetaBlock(score: hasScore ? score : null, lines: [line1, line2]);
  }
}
