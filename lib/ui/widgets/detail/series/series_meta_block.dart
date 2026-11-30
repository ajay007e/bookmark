import 'package:flutter/material.dart';

import '../../../../models/detail/series_info.dart';
import '../meta_block.dart';

/// A series' rating, certification, language and whether it is still running.
class SeriesMetaBlock extends StatelessWidget {
  const SeriesMetaBlock({super.key, this.info});

  final SeriesInfo? info; // from TMDB, null while loading or offline

  static String? _statusText(String? s) => switch (s) {
    null => null,
    'Returning Series' => 'Ongoing',
    'Ended' => 'Ended',
    'Canceled' => 'Canceled',
    _ => s,
  };

  @override
  Widget build(BuildContext context) {
    final score = info?.voteAverage;
    final hasScore = score != null && score > 0 && (info?.voteCount ?? 0) > 0;
    final language = info?.language;
    final status = _statusText(info?.status);

    final line1 = info?.certification ?? '';
    final line2 = [?language, ?status].join(' · ');

    return MetaBlock(score: hasScore ? score : null, lines: [line1, line2]);
  }
}
