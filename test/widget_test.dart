import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:bethel/app/bethel_app.dart';

void main() {
  testWidgets('BETHEL foundation loads the home dashboard', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const ProviderScope(child: BethelApp()));
    await tester.pump();

    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Verse of the day'), findsOneWidget);
  });

  testWidgets('home reading shortcut opens Bible translations', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const ProviderScope(child: BethelApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Explore the Word of God'), findsOneWidget);
    expect(find.text('Browse Bible Translations'), findsOneWidget);
  });

  testWidgets('language selection localizes the app and is persisted', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const ProviderScope(child: BethelApp()));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Language'),
      250,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Language'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('System default'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('System default'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('አማርኛ').last);
    await tester.pumpAndSettle();

    expect(find.text('ቋንቋ'), findsOneWidget);
    expect(find.text('ገጽታ'), findsOneWidget);
    expect(
      (await SharedPreferences.getInstance()).getString('app_locale'),
      'am',
    );

    await tester.tap(find.byTooltip('ተመለስ'));
    await tester.pumpAndSettle();

    expect(find.text('መነሻ'), findsOneWidget);
    expect(find.text('እንደምን አደሩ'), findsOneWidget);
  });

  testWidgets('growth goals, reflections, and activity persist locally', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const ProviderScope(child: BethelApp()));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Your spiritual rhythm'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Your spiritual rhythm'));
    await tester.pumpAndSettle();

    expect(find.text('Spiritual Growth'), findsOneWidget);
    await tester.tap(find.text('Scripture reading'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Add goal'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Add goal'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Read John daily');
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Read John daily'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Add plan'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Add plan'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'Gospel of John');
    await tester.pump();
    await tester.enterText(find.byType(TextField).at(1), 'John 1');
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Add reading'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Add reading'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'John 2');
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('John 1'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.widgetWithText(CheckboxListTile, 'John 1'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Add reflection'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('Add reflection'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'I am grateful for today.');
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('I am grateful for today.'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('I am grateful for today.'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('You logged activity on 1 day in the past 30 days.'),
      200,
      scrollable: find.byType(Scrollable).last,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await tester.pumpWidget(const ProviderScope(child: BethelApp()));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Your spiritual rhythm'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Your spiritual rhythm'));
    await tester.pumpAndSettle();

    expect(find.text('Read John daily'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Gospel of John'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('John 1'), findsOneWidget);
    expect(find.text('John 2'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('John 1'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(
      tester
          .widget<CheckboxListTile>(
            find.widgetWithText(CheckboxListTile, 'John 1'),
          )
          .value,
      isTrue,
    );
    await tester.scrollUntilVisible(
      find.text('Scripture reading'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(
      tester
          .widget<CheckboxListTile>(
            find.widgetWithText(CheckboxListTile, 'Scripture reading'),
          )
          .value,
      isTrue,
    );
    await tester.scrollUntilVisible(
      find.text('I am grateful for today.'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('I am grateful for today.'), findsOneWidget);
  });
}
