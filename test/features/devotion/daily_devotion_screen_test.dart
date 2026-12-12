import 'package:bethel/app/bethel_app.dart';
import 'package:bethel/core/providers/locale_provider.dart';
import 'package:bethel/features/devotion/data/models/daily_devotional.dart';
import 'package:bethel/features/devotion/data/repositories/devotion_repository.dart';
import 'package:bethel/features/devotion/presentation/providers/devotion_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('daily devotion follows English, Amharic, and Oromo locales', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    const translations = [
      (
        locale: 'en',
        moreLabel: 'More',
        devotionLabel: 'Daily devotion',
        title: 'A lamp for the next step',
        reflectionLabel: 'Reflection',
      ),
      (
        locale: 'am',
        moreLabel: 'ተጨማሪ',
        devotionLabel: 'የዕለት አምልኮ',
        title: 'ለቀጣዩ እርምጃ መብራት',
        reflectionLabel: 'ማሰላሰል',
      ),
      (
        locale: 'om',
        moreLabel: 'Dabalata',
        devotionLabel: 'Jireenya hafuuraa guyyaa',
        title: 'Ifa tarkaanfii itti aanuuf',
        reflectionLabel: 'Xiinxala',
      ),
    ];

    for (final translation in translations) {
      final pageData = DailyDevotionPageData(
        devotional: DailyDevotional(
          id: 'devotion-${translation.locale}',
          publishedOn: DateTime(2026, 12, 12),
          locale: translation.locale,
          title: translation.title,
          scriptureReference: 'Psalm 119:105',
          reflection: 'Test reflection',
          application: 'Test application',
          questions: const [],
        ),
        reflectionNote: '',
        isSaved: false,
      );

      await tester.pumpWidget(
        ProviderScope(
          key: ValueKey(translation.locale),
          overrides: [
            appLocaleProvider.overrideWith(
              () => _FixedLocaleController(Locale(translation.locale)),
            ),
            dailyDevotionalProvider(translation.locale)
                .overrideWith((ref) async => pageData),
          ],
          child: const BethelApp(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(translation.moreLabel));
      await tester.pumpAndSettle();
      await tester.tap(find.text(translation.devotionLabel));
      await tester.pumpAndSettle();

      expect(find.text(translation.title), findsOneWidget);
      expect(find.text(translation.reflectionLabel), findsOneWidget);
    }
  });

  testWidgets('daily devotion saves a private reflection and bookmark', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    final repository = _RecordingDevotionRepository();
    final pageData = DailyDevotionPageData(
      devotional: DailyDevotional(
        id: 'devotion-1',
        publishedOn: DateTime(2026, 12, 12),
        locale: 'en',
        title: 'A lamp for the next step',
        scriptureReference: 'Psalm 119:105',
        reflection: 'Take one faithful step.',
        application: 'Pray and choose one step.',
        questions: ['What step can you take?'],
      ),
      reflectionNote: '',
      isSaved: false,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dailyDevotionalProvider('en').overrideWith((ref) async => pageData),
          devotionRepositoryProvider.overrideWithValue(repository),
        ],
        child: const BethelApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Daily devotion'));
    await tester.pumpAndSettle();

    expect(find.text('A lamp for the next step'), findsOneWidget);
    await tester.enterText(
      find.byType(TextField),
      'I will take a patient step.',
    );
    await tester.tap(find.text('Save reflection'));
    await tester.pumpAndSettle();
    expect(repository.savedReflection, 'I will take a patient step.');

    await tester.tap(find.text('Save for later'));
    await tester.pumpAndSettle();
    expect(repository.savedAsBookmark, isTrue);
  });
}

class _RecordingDevotionRepository extends DevotionRepository {
  _RecordingDevotionRepository() : super(null);

  String? savedReflection;
  bool? savedAsBookmark;

  @override
  Future<void> saveUserState({
    required DailyDevotionPageData pageData,
    required String reflectionNote,
    required bool isSaved,
  }) async {
    savedReflection = reflectionNote.trim();
    savedAsBookmark = isSaved;
  }
}

class _FixedLocaleController extends AppLocaleController {
  _FixedLocaleController(this.locale);

  final Locale locale;

  @override
  Locale? build() => locale;
}
