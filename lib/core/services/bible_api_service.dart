import 'dart:convert';

import 'package:http/http.dart' as http;

class BibleApiService {
  static const String _baseUrl = 'https://bible.helloao.org/api';

  // Load all available Bible translations.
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

  // Load books belonging to a selected translation.
  Future<List<dynamic>> getBooks({required String translationId}) async {
    final uri = Uri.parse('$_baseUrl/$translationId/books.json');

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Unable to load Bible books');
    }

    final data = jsonDecode(response.body);

    if (data is Map && data['books'] is List) {
      return data['books'] as List<dynamic>;
    }

    throw Exception('Unexpected Bible books response');
  }

  // Load a selected Bible chapter.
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
