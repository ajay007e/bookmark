/// A streaming service, rental shop and so on.
class WatchProvider {
  const WatchProvider({required this.name, this.logoUrl});

  final String name;
  final String? logoUrl;
}

/// Where something can be watched (from TMDB, data by JustWatch).
class WatchOptions {
  const WatchOptions({
    this.link,
    this.stream = const [],
    this.free = const [],
    this.rent = const [],
    this.buy = const [],
  });

  final String? link; // TMDB's watch page, which links to each service
  final List<WatchProvider> stream;
  final List<WatchProvider> free;
  final List<WatchProvider> rent;
  final List<WatchProvider> buy;

  bool get isEmpty =>
      stream.isEmpty && free.isEmpty && rent.isEmpty && buy.isEmpty;
}
