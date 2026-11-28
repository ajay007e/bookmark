/// Extra book details from Open Library.
class BookInfo {
  const BookInfo({
    this.description,
    this.ratingAverage,
    this.ratingCount = 0,
    this.subjects = const [],
    this.language,
    this.publisher,
    this.pages,
  });

  final String? description;
  final double? ratingAverage; // out of 5
  final int ratingCount;
  final List<String> subjects;
  final String? language;
  final String? publisher;
  final int? pages; // from the chosen edition
}
