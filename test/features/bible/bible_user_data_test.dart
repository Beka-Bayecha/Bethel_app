import 'package:bethel/features/bible/data/models/bible_user_data.dart';
import 'package:bethel/features/bible/data/repositories/bible_user_data_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'persists translation, preferences, notes and reading history offline',
    () async {
      SharedPreferences.setMockInitialValues({});
      const repository = BibleUserDataRepository(supabaseClient: null);
      final timestamp = DateTime.utc(2026, 12, 12);
      final annotation = BibleVerseAnnotation(
        translationId: 'am1954',
        bookUsfm: 'JHN',
        chapter: 1,
        verse: 1,
        isBookmarked: true,
        highlightColor: '#D7B978',
        note: 'Study note',
      );
      final location = BibleReadingLocation(
        translationId: 'am1954',
        bookUsfm: 'JHN',
        chapter: 1,
        readAt: timestamp,
      );
      final data = BibleUserData.empty().copyWith(
        selectedTranslationId: 'am1954',
        fontSize: 24,
        lineSpacing: 1.8,
        annotations: {annotation.key: annotation},
        readingHistory: [location],
      );

      await repository.save(data);
      final restored = await repository.load();

      expect(restored.selectedTranslationId, 'am1954');
      expect(restored.fontSize, 24);
      expect(restored.lineSpacing, 1.8);
      expect(restored.annotations[annotation.key]?.note, 'Study note');
      expect(restored.annotations[annotation.key]?.isBookmarked, isTrue);
      expect(restored.readingHistory.single.key, location.key);
    },
  );
}
