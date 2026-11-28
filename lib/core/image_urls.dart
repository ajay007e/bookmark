/// The database stores medium images. Big views ask for a larger version.
String hdImageUrl(String url) => url
    .replaceFirst('/t/p/w342/', '/t/p/w780/') // TMDB posters
    .replaceFirst('-M.jpg', '-L.jpg'); // Open Library covers
