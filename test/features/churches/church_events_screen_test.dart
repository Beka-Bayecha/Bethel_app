import 'package:bethel/app/bethel_app.dart';
import 'package:bethel/features/churches/data/models/church_directory_item.dart';
import 'package:bethel/features/churches/data/repositories/church_directory_repository.dart';
import 'package:bethel/features/churches/presentation/providers/church_directory_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Church & Events opens directory and event details', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    final repository = _StubChurchDirectoryRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          churchDirectoryRepositoryProvider.overrideWithValue(repository),
        ],
        child: const BethelApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Church & Events'));
    await tester.pumpAndSettle();

    expect(find.text('Grace Community Church'), findsOneWidget);
    await tester.tap(find.text('Events'));
    await tester.pumpAndSettle();
    expect(find.text('Community Gathering'), findsOneWidget);
    await tester.tap(find.text('Community Gathering'));
    await tester.pumpAndSettle();
    expect(find.text('A time for fellowship and prayer.'), findsOneWidget);
  });
}

class _StubChurchDirectoryRepository extends ChurchDirectoryRepository {
  _StubChurchDirectoryRepository() : super(null);

  @override
  Future<List<ChurchDirectoryItem>> getChurches({String cityQuery = ''}) async {
    return const [
      ChurchDirectoryItem(
        id: 'church-1',
        name: 'Grace Community Church',
        city: 'Addis Ababa',
        region: 'Addis Ababa',
        address: 'Example Road',
        description: 'A local Christian congregation.',
      ),
    ];
  }

  @override
  Future<List<ChurchEvent>> getUpcomingEvents() async {
    return [
      ChurchEvent(
        id: 'event-1',
        title: 'Community Gathering',
        description: 'A time for fellowship and prayer.',
        startsAt: DateTime(2026, 12, 20, 10),
        venue: 'Main Hall',
        churchName: 'Grace Community Church',
        city: 'Addis Ababa',
      ),
    ];
  }
}
