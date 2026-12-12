import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/services/supabase_guest_auth.dart';
import '../models/daily_devotional.dart';

class DevotionRepositoryException implements Exception {
  const DevotionRepositoryException(this.message);

  final String message;

  @override
  String toString() => message;
}

class DevotionRepository {
  const DevotionRepository(this._client);

  final SupabaseClient? _client;

  Future<DailyDevotionPageData?> loadDaily(String locale) async {
    final client = _client;
    if (client == null) {
      throw const DevotionRepositoryException(
        'Supabase is not configured for this application.',
      );
    }

    try {
      final devotional =
          await _findLatest(client, locale) ??
          (locale == 'en' ? null : await _findLatest(client, 'en'));
      if (devotional == null) return null;

      final userId = await SupabaseGuestAuth(client).requireUserId();
      final userState = await client
          .from('devotional_user_state')
          .select('reflection, is_saved')
          .eq('user_id', userId)
          .eq('devotional_id', devotional.id)
          .maybeSingle();

      return DailyDevotionPageData(
        devotional: devotional,
        reflectionNote: userState?['reflection'] as String? ?? '',
        isSaved: userState?['is_saved'] as bool? ?? false,
      );
    } on DevotionRepositoryException {
      rethrow;
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        DevotionRepositoryException(error.toString()),
        stackTrace,
      );
    }
  }

  Future<void> saveUserState({
    required DailyDevotionPageData pageData,
    required String reflectionNote,
    required bool isSaved,
  }) async {
    final client = _client;
    if (client == null) {
      throw const DevotionRepositoryException(
        'Supabase is not configured for this application.',
      );
    }

    try {
      final userId = await SupabaseGuestAuth(client).requireUserId();
      final note = reflectionNote.trim();
      if (note.isEmpty && !isSaved) {
        await client
            .from('devotional_user_state')
            .delete()
            .eq('user_id', userId)
            .eq('devotional_id', pageData.devotional.id);
        return;
      }

      await client.from('devotional_user_state').upsert({
        'user_id': userId,
        'devotional_id': pageData.devotional.id,
        'reflection': note,
        'is_saved': isSaved,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
    } on DevotionRepositoryException {
      rethrow;
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        DevotionRepositoryException(error.toString()),
        stackTrace,
      );
    }
  }

  Future<DailyDevotional?> _findLatest(
    SupabaseClient client,
    String locale,
  ) async {
    final now = DateTime.now();
    final today =
        '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
    final row = await client
        .from('devotionals')
        .select(
          'id, published_on, locale, title, scripture_reference, '
          'reflection, application, questions',
        )
        .eq('is_published', true)
        .eq('locale', locale)
        .lte('published_on', today)
        .order('published_on', ascending: false)
        .limit(1)
        .maybeSingle();

    if (row == null) return null;
    return DailyDevotional.fromJson(Map<String, dynamic>.from(row));
  }
}
