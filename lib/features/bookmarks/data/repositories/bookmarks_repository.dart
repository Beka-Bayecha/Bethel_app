import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/services/supabase_guest_auth.dart';
import '../../../devotion/data/models/daily_devotional.dart';
import '../../../devotion/data/repositories/devotion_repository.dart';
import '../models/saved_devotional.dart';

class BookmarksRepositoryException implements Exception {
  const BookmarksRepositoryException(this.message);

  final String message;

  @override
  String toString() => message;
}

class BookmarksRepository {
  const BookmarksRepository(this._client);

  final SupabaseClient? _client;

  Future<List<SavedDevotional>> getSavedItems() async {
    final client = _client;
    if (client == null) {
      throw const BookmarksRepositoryException(
        'Supabase is not configured for this application.',
      );
    }

    try {
      final userId = await SupabaseGuestAuth(client).requireUserId();
      final rows = await client
          .from('devotional_user_state')
          .select(
            'reflection, is_saved, devotionals('
            'id, published_on, locale, title, scripture_reference, '
            'reflection, application, questions)',
          )
          .eq('user_id', userId)
          .order('updated_at', ascending: false);

      final savedItems = <SavedDevotional>[];
      for (final row in rows) {
        final note = row['reflection'] as String? ?? '';
        final isSaved = row['is_saved'] as bool? ?? false;
        if (!isSaved && note.trim().isEmpty) continue;

        final devotionalRow = row['devotionals'];
        if (devotionalRow is! Map) {
          throw const FormatException(
            'A saved devotional is missing its content record.',
          );
        }

        savedItems.add(
          SavedDevotional(
            devotional: DailyDevotional.fromJson(
              Map<String, dynamic>.from(devotionalRow),
            ),
            reflectionNote: note,
            isSaved: isSaved,
          ),
        );
      }

      return savedItems;
    } on BookmarksRepositoryException {
      rethrow;
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        BookmarksRepositoryException(error.toString()),
        stackTrace,
      );
    }
  }

  Future<void> saveItem({
    required SavedDevotional item,
    required String note,
    required bool isSaved,
  }) async {
    final client = _client;
    if (client == null) {
      throw const BookmarksRepositoryException(
        'Supabase is not configured for this application.',
      );
    }

    try {
      await DevotionRepository(client).saveUserState(
        pageData: DailyDevotionPageData(
          devotional: item.devotional,
          reflectionNote: item.reflectionNote,
          isSaved: item.isSaved,
        ),
        reflectionNote: note,
        isSaved: isSaved,
      );
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        BookmarksRepositoryException(error.toString()),
        stackTrace,
      );
    }
  }
}
