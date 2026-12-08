import '../../../../core/services/bible_api_service.dart';
import '../models/bible_translation.dart';

class BibleRepository {
  final BibleApiService _apiService;

  BibleRepository(this._apiService);

  Future<List<BibleTranslation>> getTranslations() async {
    final results = await _apiService.getTranslations();

    return results
        .whereType<Map<String, dynamic>>()
        .map(BibleTranslation.fromJson)
        .toList();
  }
}
