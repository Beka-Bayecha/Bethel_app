import 'dart:convert';

import 'package:http/http.dart' as http;

class BibleApiService {
  static const String _baseUrl = 'https://bible.helloao.org/api';

  Future<List<dynamic>> getTranslations() async {
    final uri = Uri.parse('$_baseUrl/available_translations.json');

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Unable to load Bible translations');
    }

    final data = jsonDecode(response.body);

    if (data is Map && data['translations'] is List) {
      return data['translations'] as List<dynamic>;
    }

    if (data is List) {
      return data;
    }

    throw Exception('Unexpected Bible API response');
  }

  Future<Map<String, dynamic>> getChapter({
    required String translationId,
    required String bookId,
    required int chapter,
  }) async {
    final uri = Uri.parse('$_baseUrl/$translationId/$bookId/$chapter.json');

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Unable to load Bible chapter');
    }

    final data = jsonDecode(response.body);

    if (data is! Map<String, dynamic>) {
      throw Exception('Invalid Bible chapter response');
    }

    return data;
  }
}
