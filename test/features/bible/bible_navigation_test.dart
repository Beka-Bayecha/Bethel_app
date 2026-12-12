import 'package:bethel/app/bethel_app.dart';
import 'package:bethel/core/services/bible_api_service.dart';
import 'package:bethel/features/bible/data/repositories/bible_repository.dart';
import 'package:bethel/features/bible/presentation/providers/bible_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('translation selector opens the local book navigation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    final bibleRepository = BibleRepository(BibleApiService());
    await tester.runAsync(
      () => bibleRepository.getBooks(translationId: 'am2000'),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [bibleRepositoryProvider.overrideWithValue(bibleRepository)],
        child: const BethelApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bible').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Browse Bible Translations'));
    await tester.pumpAndSettle();

    expect(find.text('Amharic — am2000 dataset'), findsOneWidget);
    expect(find.text('Amharic — am1954 dataset'), findsOneWidget);
    expect(find.text('Afaan Oromo — oromiffa dataset'), findsOneWidget);
    expect(find.textContaining('KJV data is not included'), findsOneWidget);

    await tester.tap(find.text('Amharic — am2000 dataset'));
    await tester.pump();
    await _pumpUntilFound(tester, find.text('Amharic — am2000'));
    await _pumpUntilFound(tester, find.text('Genesis'));
    expect(find.text('Amharic — am2000'), findsOneWidget);
    await tester.tap(find.text('Genesis'));
    await tester.pumpAndSettle();
    expect(find.text('Select a chapter · Genesis'), findsOneWidget);
    await tester.tap(
      find.descendant(of: find.byType(GridView), matching: find.text('1')),
    );
    await tester.pump();
    await _pumpUntilFound(tester, find.text('Genesis 1'));
    expect(find.text('Genesis 1'), findsOneWidget);
  });
}

Future<void> _pumpUntilFound(WidgetTester tester, Finder finder) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 500)),
  );
  await tester.pump();
  for (var index = 0; index < 100; index++) {
    if (finder.evaluate().isNotEmpty) return;
    await tester.pump(const Duration(milliseconds: 100));
  }
  fail('Expected Bible content did not appear.');
}
