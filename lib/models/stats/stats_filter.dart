import '../enums.dart';
import 'stats_period.dart';

/// Which kind of title the Stats page counts.
enum StatsFilter {
  all('All'),
  movies('Movies'),
  series('Series'),
  books('Books');

  const StatsFilter(this.label);

  final String label;

  bool accepts(MediaType t) => switch (this) {
    StatsFilter.all => true,
    StatsFilter.movies => t == MediaType.movie,
    StatsFilter.series => t == MediaType.series,
    StatsFilter.books => t == MediaType.book,
  };
}

typedef StatsKey = ({StatsPeriod period, StatsFilter filter});
