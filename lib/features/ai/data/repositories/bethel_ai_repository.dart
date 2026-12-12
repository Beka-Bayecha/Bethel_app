import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/services/supabase_guest_auth.dart';

class BethelAiRepositoryException implements Exception {
  const BethelAiRepositoryException(this.message);

  final String message;

  @override
  String toString() => message;
}

class BethelAiRepository {
  const BethelAiRepository(this._client);

  final SupabaseClient? _client;

  Future<String> ask(List<Map<String, String>> messages) async {
    final client = _client;
    if (client == null) {
      throw const BethelAiRepositoryException(
        'Supabase is not configured for this application.',
      );
    }

    try {
      await SupabaseGuestAuth(client).requireUserId();
      final response = await client.functions.invoke(
        'bethel-ai',
        body: {'messages': messages},
      );
      if (response.status < 200 || response.status >= 300) {
        throw BethelAiRepositoryException(
          'AI service returned status ${response.status}.',
        );
      }

      final data = response.data;
      if (data is! Map || data['reply'] is! String) {
        throw const FormatException('AI service returned an invalid response.');
      }
      final reply = (data['reply'] as String).trim();
      if (reply.isEmpty) {
        throw const FormatException('AI service returned an empty response.');
      }
      return reply;
    } on BethelAiRepositoryException {
      rethrow;
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        BethelAiRepositoryException(error.toString()),
        stackTrace,
      );
    }
  }
}
