/// Extra details of one episode (fetched when the season page opens).
class EpisodeDetail {
  const EpisodeDetail({
    this.title,
    this.overview,
    this.stillUrl,
    this.voteAverage,
    this.runtime,
    this.airDate,
  });

  final String? title;
  final String? overview;
  final String? stillUrl;
  final double? voteAverage; // out of 10
  final int? runtime; // minutes
  final DateTime? airDate;
}

class SeasonDetail {
  const SeasonDetail({this.posterUrl, this.airDate, this.episodes = const {}});

  final String? posterUrl;
  final DateTime? airDate;
  final Map<int, EpisodeDetail> episodes; // by episode number
}
