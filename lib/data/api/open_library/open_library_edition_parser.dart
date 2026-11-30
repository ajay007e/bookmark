/// Language, publisher and page count of one edition of a book.
typedef BookEdition = ({String? language, String? publisher, int? pages});

const BookEdition noEdition = (language: null, publisher: null, pages: null);

const _languages = {
  'eng': 'English',
  'fre': 'French',
  'fra': 'French',
  'ger': 'German',
  'deu': 'German',
  'spa': 'Spanish',
  'ita': 'Italian',
  'por': 'Portuguese',
  'rus': 'Russian',
  'jpn': 'Japanese',
  'chi': 'Chinese',
  'zho': 'Chinese',
  'dut': 'Dutch',
  'nld': 'Dutch',
  'swe': 'Swedish',
  'nor': 'Norwegian',
  'dan': 'Danish',
  'fin': 'Finnish',
  'pol': 'Polish',
  'tur': 'Turkish',
  'ara': 'Arabic',
  'heb': 'Hebrew',
  'hin': 'Hindi',
  'kor': 'Korean',
  'lat': 'Latin',
  'gre': 'Greek',
  'ell': 'Greek',
  'cze': 'Czech',
  'hun': 'Hungarian',
  'ukr': 'Ukrainian',
};

/// Picks the most prominent English edition from an editions answer.
BookEdition openLibraryEdition(dynamic data) {
  final entries = ((data['entries'] as List?) ?? const [])
      .cast<Map<String, dynamic>>();

  bool english(Map<String, dynamic> e) =>
      ((e['languages'] as List?) ?? const []).any(
        (l) => (l as Map)['key'] == '/languages/eng',
      );
  bool hasPublisher(Map<String, dynamic> e) =>
      ((e['publishers'] as List?) ?? const []).isNotEmpty;

  final pick =
      entries.where((e) => english(e) && hasPublisher(e)).firstOrNull ??
      entries.where(hasPublisher).firstOrNull ??
      entries.firstOrNull;
  if (pick == null) return noEdition;

  final langs = (pick['languages'] as List?) ?? const [];
  final code = langs.isEmpty
      ? null
      : ((langs.first as Map)['key'] as String?)?.split('/').last;
  final publishers = (pick['publishers'] as List?) ?? const [];

  return (
    language: code == null ? null : (_languages[code] ?? code.toUpperCase()),
    publisher: publishers.isEmpty ? null : '${publishers.first}',
    pages: (pick['number_of_pages'] as num?)?.toInt(),
  );
}
