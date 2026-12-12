import 'package:bethel/app/bethel_app.dart';
import 'package:bethel/features/learning/data/models/learning_lesson.dart';
import 'package:bethel/features/learning/data/repositories/learning_repository.dart';
import 'package:bethel/features/learning/presentation/providers/learning_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Bible Study lessons save private notes and completion', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    final repository = _RecordingLearningRepository();
    const lesson = LearningLesson(
      id: 'lesson-1',
      slug: 'sermon-on-the-mount',
      category: 'bible_study',
      locale: 'en',
      title: 'Listening to the Sermon on the Mount',
      summary: 'Notice the setting and message in Matthew 5.',
      scriptureReference: 'Matthew 5:1-12',
      content: 'Read slowly and observe repeated ideas.',
      questions: ['What stands out as you read?'],
    );
    const lessonData = LearningLessonData(
      lesson: lesson,
      note: '',
      isCompleted: false,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          learningLessonsProvider(('bible_study', 'en'))
              .overrideWith((ref) async => [lesson]),
          learningLessonProvider(('bible_study', 'sermon-on-the-mount', 'en'))
              .overrideWith((ref) async => lessonData),
          learningRepositoryProvider.overrideWithValue(repository),
        ],
        child: const BethelApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bible Study'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(lesson.title));
    await tester.pumpAndSettle();

    expect(
      find.text('Read slowly and observe repeated ideas.'),
      findsOneWidget,
    );
    await tester.enterText(find.byType(TextField), 'Read with patience.');
    await tester.tap(find.text('Save notes'));
    await tester.pumpAndSettle();
    expect(repository.savedNote, 'Read with patience.');

    await tester.tap(find.text('Mark lesson complete'));
    await tester.pumpAndSettle();
    expect(repository.savedCompletion, isTrue);
  });
}

class _RecordingLearningRepository extends LearningRepository {
  _RecordingLearningRepository() : super(null);

  String? savedNote;
  bool? savedCompletion;

  @override
  Future<void> saveProgress({
    required LearningLesson lesson,
    required String note,
    required bool isCompleted,
  }) async {
    savedNote = note.trim();
    savedCompletion = isCompleted;
  }
}
