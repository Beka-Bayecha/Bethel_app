import 'package:bethel/core/services/bible_api_service.dart';
import 'package:bethel/features/bible/data/repositories/bible_repository.dart';
import 'package:bethel/features/bible/presentation/bible_error_message.dart';
import 'package:bethel/generated/l10n/app_localizations_en.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late BibleRepository repository;

  setUp(() {
    repository = BibleRepository(BibleApiService());
  });

  test(
    'loads 66 ordered books independently for each local translation',
    () async {
      final translations = await repository.getTranslations();
      expect(translations.map((translation) => translation.id), [
        'am2000',
        'am1954',
        'oromiffa',
      ]);

      for (final translation in translations) {
        final books = await repository.getBooks(translationId: translation.id);
        expect(books, hasLength(66));
        expect(books[8].commonName, '1 Samuel');
        for (var index = 0; index < books.length; index++) {
          expect(books[index].bookNumber, index + 1);
          expect(books[index].usfm, isNotEmpty);
          expect(books[index].numberOfChapters, greaterThan(0));
          expect(books[index].testament, index < 39 ? 'old' : 'new');
        }
      }
    },
  );

  test(
    'loads requested sample chapters with sorted source verse numbers',
    () async {
      const sampleBooks = {
        'Genesis': ('GEN', 1, 31),
        'Psalms': ('PSA', 23, null),
        'John': ('JHN', 1, 52),
      };

      for (final translation in await repository.getTranslations()) {
        final books = await repository.getBooks(translationId: translation.id);
        for (final sample in sampleBooks.entries) {
          final book = books.firstWhere((item) => item.usfm == sample.value.$1);
          final chapter = await repository.getChapter(
            translationId: translation.id,
            bookId: book.usfm!,
            chapterNumber: sample.value.$2,
          );
          final numbers = chapter.verses.map((verse) => verse.number).toList();

          expect(numbers, orderedEquals([...numbers]..sort()));
          expect(numbers.first, 1);
          expect(numbers.last, greaterThan(0));
          if (sample.value.$3 case final expectedCount?) {
            expect(numbers, hasLength(expectedCount));
          }
          expect(chapter.verses.any((verse) => verse.hasText), isTrue);
        }
      }
    },
  );

  test('search returns references from the selected dataset', () async {
    for (final translation in await repository.getTranslations()) {
      final genesis = await repository.getChapter(
        translationId: translation.id,
        bookId: 'GEN',
        chapterNumber: 1,
      );
      final firstVerse = genesis.verses.firstWhere((verse) => verse.hasText);
      final query = String.fromCharCodes(firstVerse.text.runes.take(2));

      final results = await repository.search(
        translationId: translation.id,
        query: query,
      );

      expect(results.first.book.usfm, 'GEN');
      expect(results.first.chapter, 1);
      expect(results.first.verse, firstVerse.number);
      expect(results.first.text, firstVerse.text);
    }
  });

  test(
    'preserves Ethiopic text and handles empty source verse entries',
    () async {
      final amharic = await repository.getChapter(
        translationId: 'am2000',
        bookId: 'GEN',
        chapterNumber: 1,
      );
      expect(
        amharic.verses.first.text.runes.any(
          (rune) => rune >= 0x1200 && rune <= 0x137f,
        ),
        isTrue,
      );

      final oromoJohn = await repository.getChapter(
        translationId: 'oromiffa',
        bookId: 'JHN',
        chapterNumber: 1,
      );
      expect(oromoJohn.verses, hasLength(52));
      expect(oromoJohn.verses.where((verse) => !verse.hasText), hasLength(1));
    },
  );

  test(
    'handles missing offline assets with localized setup instructions',
    () async {
      final missingAssetsRepository = BibleRepository(
        BibleApiService(),
        assetBundle: _MissingAssetBundle(),
      );
      const error = BibleAssetsUnavailableException('am2000');

      await expectLater(
        missingAssetsRepository.getBooks(translationId: 'am2000'),
        throwsA(isA<BibleAssetsUnavailableException>()),
      );
      expect(
        bibleErrorMessage(
          AppLocalizationsEn(),
          error,
          fallback: 'Unable to load Bible',
        ),
        contains('assets/bible/am2000/'),
      );
    },
  );
}

class _MissingAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    throw FlutterError('Unable to load asset: "$key".');
  }
}
