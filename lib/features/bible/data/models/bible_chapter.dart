class BibleVerse {
  const BibleVerse({required this.number, required this.text});

  final int number;
  final String text;

  bool get hasText => text.trim().isNotEmpty;
}

class BibleChapter {
  const BibleChapter({required this.number, required this.verses});

  final int number;
  final List<BibleVerse> verses;

  factory BibleChapter.fromLocalJson(Map<String, dynamic> json) {
    final chapterNumber = json['chapter'];
    final rawVerses = json['verses'];
    if (chapterNumber is! int || chapterNumber < 1 || rawVerses is! Map) {
      throw const FormatException('Invalid Bible chapter data.');
    }

    final verses = <BibleVerse>[];
    for (final entry in rawVerses.entries) {
      final number = int.tryParse(entry.key.toString());
      final text = entry.value;
      if (number == null || number < 1 || text is! String) {
        throw const FormatException('Invalid Bible verse data.');
      }
      verses.add(BibleVerse(number: number, text: text));
    }
    verses.sort((a, b) => a.number.compareTo(b.number));

    return BibleChapter(number: chapterNumber, verses: verses);
  }
}
