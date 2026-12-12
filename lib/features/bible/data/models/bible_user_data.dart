class BibleVerseAnnotation {
  const BibleVerseAnnotation({
    required this.translationId,
    required this.bookUsfm,
    required this.chapter,
    required this.verse,
    this.isBookmarked = false,
    this.highlightColor,
    this.note = '',
  });

  final String translationId;
  final String bookUsfm;
  final int chapter;
  final int verse;
  final bool isBookmarked;
  final String? highlightColor;
  final String note;

  String get key => bibleVerseKey(translationId, bookUsfm, chapter, verse);

  bool get isEmpty =>
      !isBookmarked && highlightColor == null && note.trim().isEmpty;

  Map<String, dynamic> toJson() => {
    'translation_id': translationId,
    'book_usfm': bookUsfm,
    'chapter': chapter,
    'verse': verse,
    'is_bookmarked': isBookmarked,
    'highlight_color': highlightColor,
    'note': note,
  };

  factory BibleVerseAnnotation.fromJson(Map<String, dynamic> json) {
    final translationId = json['translation_id'];
    final bookUsfm = json['book_usfm'];
    final chapter = json['chapter'];
    final verse = json['verse'];
    final isBookmarked = json['is_bookmarked'];
    final note = json['note'];
    final highlightColor = json['highlight_color'];

    if (translationId is! String ||
        bookUsfm is! String ||
        chapter is! int ||
        verse is! int ||
        isBookmarked is! bool ||
        note is! String ||
        (highlightColor != null && highlightColor is! String)) {
      throw const FormatException('Invalid saved Bible verse data.');
    }

    return BibleVerseAnnotation(
      translationId: translationId,
      bookUsfm: bookUsfm,
      chapter: chapter,
      verse: verse,
      isBookmarked: isBookmarked,
      highlightColor: highlightColor as String?,
      note: note,
    );
  }
}

class BibleReadingLocation {
  const BibleReadingLocation({
    required this.translationId,
    required this.bookUsfm,
    required this.chapter,
    required this.readAt,
  });

  final String translationId;
  final String bookUsfm;
  final int chapter;
  final DateTime readAt;

  String get key => '$translationId:$bookUsfm:$chapter';

  Map<String, dynamic> toJson() => {
    'translation_id': translationId,
    'book_usfm': bookUsfm,
    'chapter': chapter,
    'read_at': readAt.toUtc().toIso8601String(),
  };

  factory BibleReadingLocation.fromJson(Map<String, dynamic> json) {
    final translationId = json['translation_id'];
    final bookUsfm = json['book_usfm'];
    final chapter = json['chapter'];
    final readAt = json['read_at'];
    if (translationId is! String ||
        bookUsfm is! String ||
        chapter is! int ||
        readAt is! String) {
      throw const FormatException('Invalid Bible reading history data.');
    }

    return BibleReadingLocation(
      translationId: translationId,
      bookUsfm: bookUsfm,
      chapter: chapter,
      readAt: DateTime.parse(readAt),
    );
  }
}

class BibleUserData {
  const BibleUserData({
    required this.selectedTranslationId,
    required this.fontSize,
    required this.lineSpacing,
    required this.annotations,
    required this.readingHistory,
    this.syncPending = false,
    this.syncError = '',
  });

  factory BibleUserData.empty() => const BibleUserData(
    selectedTranslationId: 'am2000',
    fontSize: 21,
    lineSpacing: 1.65,
    annotations: {},
    readingHistory: [],
  );

  final String selectedTranslationId;
  final double fontSize;
  final double lineSpacing;
  final Map<String, BibleVerseAnnotation> annotations;
  final List<BibleReadingLocation> readingHistory;
  final bool syncPending;
  final String syncError;

  BibleUserData copyWith({
    String? selectedTranslationId,
    double? fontSize,
    double? lineSpacing,
    Map<String, BibleVerseAnnotation>? annotations,
    List<BibleReadingLocation>? readingHistory,
    bool? syncPending,
    String? syncError,
  }) {
    return BibleUserData(
      selectedTranslationId:
          selectedTranslationId ?? this.selectedTranslationId,
      fontSize: fontSize ?? this.fontSize,
      lineSpacing: lineSpacing ?? this.lineSpacing,
      annotations: annotations ?? this.annotations,
      readingHistory: readingHistory ?? this.readingHistory,
      syncPending: syncPending ?? this.syncPending,
      syncError: syncError ?? this.syncError,
    );
  }

  Map<String, dynamic> toJson() => {
    'selected_translation_id': selectedTranslationId,
    'font_size': fontSize,
    'line_spacing': lineSpacing,
    'annotations': annotations.values.map((item) => item.toJson()).toList(),
    'reading_history': readingHistory.map((item) => item.toJson()).toList(),
  };

  factory BibleUserData.fromJson(Map<String, dynamic> json) {
    final selectedTranslationId = json['selected_translation_id'];
    final fontSize = json['font_size'];
    final lineSpacing = json['line_spacing'];
    final rawAnnotations = json['annotations'];
    final rawHistory = json['reading_history'];
    if (selectedTranslationId is! String ||
        fontSize is! num ||
        lineSpacing is! num ||
        rawAnnotations is! List ||
        rawHistory is! List) {
      throw const FormatException('Invalid Bible preferences data.');
    }

    final annotations = <String, BibleVerseAnnotation>{};
    for (final rawAnnotation in rawAnnotations) {
      if (rawAnnotation is! Map) {
        throw const FormatException('Invalid saved Bible verse data.');
      }
      final annotation = BibleVerseAnnotation.fromJson(
        Map<String, dynamic>.from(rawAnnotation),
      );
      annotations[annotation.key] = annotation;
    }

    final history = <BibleReadingLocation>[];
    for (final rawLocation in rawHistory) {
      if (rawLocation is! Map) {
        throw const FormatException('Invalid Bible reading history data.');
      }
      history.add(
        BibleReadingLocation.fromJson(Map<String, dynamic>.from(rawLocation)),
      );
    }

    return BibleUserData(
      selectedTranslationId: selectedTranslationId,
      fontSize: fontSize.toDouble(),
      lineSpacing: lineSpacing.toDouble(),
      annotations: annotations,
      readingHistory: history,
    );
  }
}

String bibleVerseKey(
  String translationId,
  String usfm,
  int chapter,
  int verse,
) {
  return '$translationId:$usfm:$chapter:$verse';
}
