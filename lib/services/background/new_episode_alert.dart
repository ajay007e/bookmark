import '../../data/database/app_database.dart';

/// One series that has episodes to tell the user about.
class NewEpisodeAlert {
  NewEpisodeAlert(this.seriesId, this.title, this.imageUrl, this.episodes);

  final int seriesId;
  final String title;
  final String? imageUrl; // wide backdrop, or the poster as a fallback
  final List<Episode> episodes;

  String get body {
    if (episodes.length == 1) {
      final e = episodes.first;
      final name = (e.title == null || e.title!.isEmpty) ? '' : ' · ${e.title}';
      return 'S${e.seasonNumber} E${e.episodeNumber}$name is out';
    }
    return '${episodes.length} new episodes are out';
  }
}
