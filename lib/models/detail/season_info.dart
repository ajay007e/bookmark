/// One season, as listed on the series page.
class SeasonInfo {
  const SeasonInfo({
    required this.number,
    this.overview,
    this.posterUrl,
    this.voteAverage,
    this.airDate,
    this.episodeCount = 0,
  });

  final int number;
  final String? overview;
  final String? posterUrl;
  final double? voteAverage; // out of 10
  final DateTime? airDate;
  final int episodeCount;
}
