import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:bethel/app/bethel_app.dart';

void main() {
  testWidgets('BETHEL foundation loads the home dashboard',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      const ProviderScope(child: BethelApp()),
    );
    await tester.pump();

    expect(find.text('Good morning'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Verse of the day'), findsOneWidget);
  });
}
