import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../../core/services/bible_api_service.dart';
import '../models/bible_book.dart';
import '../models/bible_chapter.dart';
import '../models/bible_search_result.dart';
import '../models/bible_translation.dart';

class BibleAssetsUnavailableException implements Exception {
  const BibleAssetsUnavailableException(this.translationId);

  final String translationId;

  @override
  String toString() =>
      'Offline Bible files for $translationId are not included in this build.';
}

class BibleRepository {
  BibleRepository(this._apiService, {AssetBundle? assetBundle})
    : _assetBundle = assetBundle ?? rootBundle;

  static const _bookFiles = <String>[
    'Genesis',
    'Exodus',
    'Leviticus',
    'Numbers',
    'Deuteronomy',
    'Joshua',
    'Judges',
    'Ruth',
    '1_Samuel',
    '2_Samuel',
    '1_Kings',
    '2_Kings',
    '1_Chronicles',
    '2_Chronicles',
    'Ezra',
    'Nehemiah',
    'Esther',
    'Job',
    'Psalms',
    'Proverbs',
    'Ecclesiastes',
    'Song_of_Solomon',
    'Isaiah',
    'Jeremiah',
    'Lamentations',
    'Ezekiel',
    'Daniel',
    'Hosea',
    'Joel',
    'Amos',
    'Obadiah',
    'Jonah',
    'Micah',
    'Nahum',
    'Habakkuk',
    'Zephaniah',
    'Haggai',
    'Zechariah',
    'Malachi',
    'Matthew',
    'Mark',
    'Luke',
    'John',
    'Acts',
    'Romans',
    '1_Corinthians',
    '2_Corinthians',
    'Galatians',
    'Ephesians',
    'Philippians',
    'Colossians',
    '1_Thessalonians',
    '2_Thessalonians',
    '1_Timothy',
    '2_Timothy',
    'Titus',
    'Philemon',
    'Hebrews',
    'James',
    '1_Peter',
    '2_Peter',
    '1_John',
    '2_John',
    '3_John',
    'Jude',
    'Revelation',
  ];

  static const _usfmByBookNumber = <String>[
    'GEN',
    'EXO',
    'LEV',
    'NUM',
    'DEU',
    'JOS',
    'JDG',
    'RUT',
    '1SA',
    '2SA',
    '1KI',
    '2KI',
    '1CH',
    '2CH',
    'EZR',
    'NEH',
    'EST',
    'JOB',
    'PSA',
    'PRO',
    'ECC',
    'SNG',
    'ISA',
    'JER',
    'LAM',
    'EZK',
    'DAN',
    'HOS',
    'JOL',
    'AMO',
    'OBA',
    'JON',
    'MIC',
    'NAM',
    'HAB',
    'ZEP',
    'HAG',
    'ZEC',
    'MAL',
    'MAT',
    'MRK',
    'LUK',
    'JHN',
    'ACT',
    'ROM',
    '1CO',
    '2CO',
    'GAL',
    'EPH',
    'PHP',
    'COL',
    '1TH',
    '2TH',
    '1TI',
    '2TI',
    'TIT',
    'PHM',
    'HEB',
    'JAS',
    '1PE',
    '2PE',
    '1JN',
    '2JN',
    '3JN',
    'JUD',
    'REV',
  ];

  final BibleApiService _apiService;
  final AssetBundle _assetBundle;
  final Map<String, Future<List<Map<String, dynamic>>>> _booksCache = {};

  Future<List<BibleTranslation>> getTranslations() async {
    return BibleTranslation.localTranslations;
  }

  Future<List<BibleTranslation>> getApiTranslations() async {
    final results = await _apiService.getTranslations();
    return results
        .whereType<Map<String, dynamic>>()
        .map(BibleTranslation.fromJson)
        .toList();
  }

  Future<List<BibleBook>> getBooks({required String translationId}) async {
    final data = await _loadBooks(translationId);
    final books = data.map(BibleBook.fromJson).toList()
      ..sort((a, b) => a.bookNumber.compareTo(b.bookNumber));
    return books;
  }

  Future<BibleChapter> getChapter({
    required String translationId,
    required String bookId,
    required int chapterNumber,
  }) async {
    if (chapterNumber < 1) {
      throw ArgumentError.value(
        chapterNumber,
        'chapterNumber',
        'Chapter must be positive',
      );
    }

    final data = await _loadBooks(translationId);
    final book = data.firstWhere(
      (item) => item['usfm'] == bookId,
      orElse: () => throw ArgumentError.value(
        bookId,
        'bookId',
        'Bible book was not found',
      ),
    );
    final chapters = book['chapters'] as List<dynamic>;
    if (chapterNumber > chapters.length) {
      throw RangeError.range(
        chapterNumber,
        1,
        chapters.length,
        'chapterNumber',
      );
    }

    return BibleChapter.fromLocalJson(
      Map<String, dynamic>.from(chapters[chapterNumber - 1] as Map),
    );
  }

  Future<List<BibleSearchResult>> search({
    required String translationId,
    required String query,
    int limit = 100,
  }) async {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) return const [];
    if (limit < 1) {
      throw ArgumentError.value(
        limit,
        'limit',
        'Search limit must be positive',
      );
    }

    final books = await _loadBooks(translationId);
    final resultMaps = await compute(_searchBibleBooks, {
      'books': books,
      'query': normalizedQuery,
      'limit': limit,
    });

    return resultMaps.map((result) {
      return BibleSearchResult(
        book: BibleBookReference(
          bookNumber: result['bookNumber'] as int,
          usfm: result['usfm'] as String,
          name: result['book'] as String,
        ),
        chapter: result['chapter'] as int,
        verse: result['verse'] as int,
        text: result['text'] as String,
      );
    }).toList();
  }

  Future<List<Map<String, dynamic>>> _loadBooks(String translationId) async {
    if (!BibleTranslation.localTranslations.any(
      (translation) => translation.id == translationId,
    )) {
      throw ArgumentError.value(
        translationId,
        'translationId',
        'Local Bible translation is not available',
      );
    }

    final future = _booksCache.putIfAbsent(
      translationId,
      () => _readAndParseBooks(translationId),
    );
    try {
      return await future;
    } catch (error, stackTrace) {
      _booksCache.remove(translationId);
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  Future<List<Map<String, dynamic>>> _readAndParseBooks(
    String translationId,
  ) async {
    late final List<String> jsonFiles;
    try {
      jsonFiles = await Future.wait(
        _bookFiles.map((fileName) {
          return _assetBundle.loadString(
            'assets/bible/$translationId/$fileName.json',
          );
        }),
      );
    } on FlutterError catch (error, stackTrace) {
      Error.throwWithStackTrace(
        BibleAssetsUnavailableException(translationId),
        stackTrace,
      );
    }

    final books = await compute(_decodeBibleBooks, {
      'translationId': translationId,
      'jsonFiles': jsonFiles,
      'usfmByBookNumber': _usfmByBookNumber,
    });
    if (books.length != 66) {
      throw FormatException(
        'Expected 66 books for $translationId; found ${books.length}.',
      );
    }
    return books;
  }
}

List<Map<String, dynamic>> _decodeBibleBooks(Map<String, dynamic> input) {
  final translationId = input['translationId'] as String;
  final jsonFiles = input['jsonFiles'] as List<dynamic>;
  final usfmByBookNumber = input['usfmByBookNumber'] as List<dynamic>;
  final books = <Map<String, dynamic>>[];
  final seenBookNumbers = <int>{};
  final seenUsfm = <String>{};

  for (final jsonFile in jsonFiles) {
    final decoded = jsonDecode(jsonFile as String);
    if (decoded is! Map<String, dynamic>) {
      throw FormatException('A Bible book in $translationId is not an object.');
    }

    final bookNumber = decoded['book_number'];
    final usfm = decoded['usfm'];
    final rawChapters = decoded['chapters'];
    if (decoded['translation'] != translationId ||
        bookNumber is! int ||
        bookNumber < 1 ||
        bookNumber > 66 ||
        usfm is! String ||
        usfm != usfmByBookNumber[bookNumber - 1] ||
        decoded['book'] is! String ||
        decoded['testament'] != (bookNumber <= 39 ? 'old' : 'new') ||
        rawChapters is! List ||
        rawChapters.isEmpty) {
      throw FormatException(
        'Invalid book metadata for $translationId: ${decoded['book']}.',
      );
    }
    if (!seenBookNumbers.add(bookNumber) || !seenUsfm.add(usfm)) {
      throw FormatException(
        'Duplicate Bible book metadata for $translationId: $usfm.',
      );
    }

    for (var index = 0; index < rawChapters.length; index++) {
      final chapter = rawChapters[index];
      if (chapter is! Map<String, dynamic> ||
          chapter['chapter'] != index + 1 ||
          chapter['verses'] is! Map<String, dynamic>) {
        throw FormatException(
          'Invalid chapter ordering or structure in $translationId $usfm.',
        );
      }

      for (final entry in (chapter['verses'] as Map<String, dynamic>).entries) {
        if (int.tryParse(entry.key) == null || entry.value is! String) {
          throw FormatException(
            'Invalid verse data in $translationId $usfm '
            '${chapter['chapter']}:${entry.key}.',
          );
        }
      }
    }

    books.add(decoded);
  }

  if (seenBookNumbers.length != 66 || seenUsfm.length != 66) {
    throw FormatException('The $translationId catalog is incomplete.');
  }
  books.sort(
    (a, b) => (a['book_number'] as int).compareTo(b['book_number'] as int),
  );
  return books;
}

List<Map<String, dynamic>> _searchBibleBooks(Map<String, dynamic> input) {
  final books = input['books'] as List<dynamic>;
  final query = input['query'] as String;
  final limit = input['limit'] as int;
  final results = <Map<String, dynamic>>[];

  for (final rawBook in books) {
    final book = rawBook as Map<String, dynamic>;
    for (final rawChapter in book['chapters'] as List<dynamic>) {
      final chapter = rawChapter as Map<String, dynamic>;
      final verses = chapter['verses'] as Map<String, dynamic>;
      final verseNumbers = verses.keys.map(int.parse).toList()..sort();
      for (final verseNumber in verseNumbers) {
        final text = verses['$verseNumber'] as String;
        if (text.trim().isEmpty || !text.toLowerCase().contains(query)) {
          continue;
        }
        results.add({
          'bookNumber': book['book_number'],
          'usfm': book['usfm'],
          'book': book['book'],
          'chapter': chapter['chapter'],
          'verse': verseNumber,
          'text': text,
        });
        if (results.length == limit) return results;
      }
    }
  }
  return results;
}
