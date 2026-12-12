import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:bethel/features/growth/data/repositories/growth_repository.dart';

void main() {
  test('loads existing growth records without a readingPlans field', () async {
    SharedPreferences.setMockInitialValues({
      'growth_data_v1': jsonEncode({
        'version': 1,
        'goals': [],
        'journalEntries': [],
        'days': [],
      }),
    });

    final data = await GrowthRepository().load();

    expect(data.readingPlans, isEmpty);
    expect(data.goals, isEmpty);
    expect(data.journalEntries, isEmpty);
  });
}
