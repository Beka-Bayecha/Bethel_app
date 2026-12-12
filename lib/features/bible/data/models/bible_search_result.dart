class BibleBookReference {
  const BibleBookReference({
    required this.bookNumber,
    required this.usfm,
    required this.name,
  });

  final int bookNumber;
  final String usfm;
  final String name;
}

class BibleSearchResult {
  const BibleSearchResult({
    required this.book,
    required this.chapter,
    required this.verse,
    required this.text,
  });

  final BibleBookReference book;
  final int chapter;
  final int verse;
  final String text;
}
