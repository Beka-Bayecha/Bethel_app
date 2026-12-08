import 'package:flutter/foundation.dart';

import '../../../../core/services/bible_api_service.dart';
import '../models/bible_translation.dart';

class BibleRepository {
  final BibleApiService _apiService;

  BibleRepository(this._apiService);

  Future<List<BibleTranslation>> getTranslations() async {
    final results = await _apiService.getTranslations();

    debugPrint('========== BIBLE CATALOG ==========');

    for (final item in results) {
      if (item is! Map) continue;

      final language = item['language']?.toString().toLowerCase() ?? '';

      if (language.contains('eng') ||
          language.contains('amh') ||
          language.contains('orm') ||
          language.contains('or')) {
        debugPrint(
          'ID: ${item['id']} | '
          'Name: ${item['name']} | '
          'English name: ${item['englishName']} | '
          'Language: ${item['language']} | '
          'Short name: ${item['shortName']}',
        );
      }
    }

    debugPrint('========== END CATALOG ==========');

    return results
        .whereType<Map<String, dynamic>>()
        .map(BibleTranslation.fromJson)
        .toList();
  }
}
