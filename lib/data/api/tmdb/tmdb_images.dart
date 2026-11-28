// Full addresses for the image paths TMDB returns, in the sizes the app uses.

String? _image(String size, String? path) =>
    path == null ? null : 'https://image.tmdb.org/t/p/$size$path';

/// Posters of movies, series and seasons.
String? tmdbPoster(String? path) => _image('w342', path);

/// Photos of cast members.
String? tmdbProfile(String? path) => _image('w185', path);

/// Logos of streaming services.
String? tmdbLogo(String? path) => _image('w92', path);

/// A picture from an episode.
String? tmdbStill(String? path) => _image('w300', path);

/// The wide image of a series.
String? tmdbBackdrop(String? path) => _image('w780', path);
