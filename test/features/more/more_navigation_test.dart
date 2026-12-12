import 'package:bethel/app/bethel_app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Reading Plans opens the focused plan manager', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const ProviderScope(child: BethelApp()));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reading Plans'));
    await tester.pumpAndSettle();

    expect(find.text('Spiritual Growth'), findsNothing);
    expect(find.text('Reading Plans'), findsWidgets);
    await tester.tap(find.text('Add plan'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'Gospel reading');
    await tester.enterText(find.byType(TextField).at(1), 'Mark 1');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Gospel reading'), findsOneWidget);
    expect(find.text('Mark 1'), findsOneWidget);
  });

  testWidgets('Guest mode opens its data and session information', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const ProviderScope(child: BethelApp()));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Guest mode'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.textContaining('anonymous session'),
      ),
      findsOneWidget,
    );
  });
}
