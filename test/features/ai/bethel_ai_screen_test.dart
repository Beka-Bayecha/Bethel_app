import 'package:bethel/app/bethel_app.dart';
import 'package:bethel/features/ai/data/repositories/bethel_ai_repository.dart';
import 'package:bethel/features/ai/presentation/providers/bethel_ai_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('BETHEL AI sends a question and displays the response', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    final repository = _RecordingAiRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [bethelAiRepositoryProvider.overrideWithValue(repository)],
        child: const BethelApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('BETHEL AI'));
    await tester.pumpAndSettle();

    expect(
      find.text('Ask about Scripture, faith, or Christian living.'),
      findsOneWidget,
    );
    await tester.enterText(find.byType(TextField), 'How can I practice mercy?');
    await tester.tap(find.byIcon(Icons.arrow_upward_rounded));
    await tester.pumpAndSettle();

    expect(repository.lastMessages?.last['role'], 'user');
    expect(
      repository.lastMessages?.last['content'],
      'How can I practice mercy?',
    );
    expect(find.text('Start with attentive listening.'), findsOneWidget);
  });
}

class _RecordingAiRepository extends BethelAiRepository {
  _RecordingAiRepository() : super(null);

  List<Map<String, String>>? lastMessages;

  @override
  Future<String> ask(List<Map<String, String>> messages) async {
    lastMessages = messages;
    return 'Start with attentive listening.';
  }
}
