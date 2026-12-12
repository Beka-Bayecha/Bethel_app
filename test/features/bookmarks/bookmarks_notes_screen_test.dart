import 'package:bethel/app/bethel_app.dart';
import 'package:bethel/features/bookmarks/data/models/saved_devotional.dart';
import 'package:bethel/features/bookmarks/data/repositories/bookmarks_repository.dart';
import 'package:bethel/features/bookmarks/presentation/providers/bookmarks_provider.dart';
import 'package:bethel/features/devotion/data/models/daily_devotional.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Bookmarks & Notes edits notes and removes saved devotionals', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    final repository = _RecordingBookmarksRepository();
    final savedItem = SavedDevotional(
      devotional: DailyDevotional(
        id: 'devotion-1',
        publishedOn: DateTime(2026, 12, 12),
        locale: 'en',
        title: 'A lamp for the next step',
        scriptureReference: 'Psalm 119:105',
        reflection: 'Reflection content.',
        application: 'Application content.',
        questions: const [],
      ),
      reflectionNote: 'My existing note',
      isSaved: true,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          savedDevotionalsProvider.overrideWith((ref) async => [savedItem]),
          bookmarksRepositoryProvider.overrideWithValue(repository),
        ],
        child: const BethelApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bookmarks & Notes'));
    await tester.pumpAndSettle();

    expect(find.text('A lamp for the next step'), findsOneWidget);
    await tester.enterText(
      find.byType(TextField),
      'I will trust God with the next step.',
    );
    await tester.tap(find.text('Save reflection'));
    await tester.pumpAndSettle();
    expect(repository.savedNote, 'I will trust God with the next step.');

    await tester.tap(find.text('Remove saved devotional'));
    await tester.pumpAndSettle();
    expect(repository.isSaved, isFalse);
  });
}

class _RecordingBookmarksRepository extends BookmarksRepository {
  _RecordingBookmarksRepository() : super(null);

  String? savedNote;
  bool? isSaved;

  @override
  Future<void> saveItem({
    required SavedDevotional item,
    required String note,
    required bool isSaved,
  }) async {
    savedNote = note.trim();
    this.isSaved = isSaved;
  }
}
