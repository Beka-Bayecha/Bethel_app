import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/services/supabase_guest_auth.dart';
import '../models/learning_lesson.dart';

class LearningRepositoryException implements Exception {
  const LearningRepositoryException(this.message);

  final String message;

  @override
  String toString() => message;
}

class LearningRepository {
  const LearningRepository(this._client);

  final SupabaseClient? _client;

  Future<List<LearningLesson>> getLessons({
    required String category,
    required String locale,
  }) async {
    final client = _requireClient();
    try {
      var rows = await _findLessons(client, category, locale);
      if (rows.isEmpty && locale != 'en') {
        rows = await _findLessons(client, category, 'en');
      }
      return rows
          .map((row) => LearningLesson.fromJson(Map<String, dynamic>.from(row)))
          .toList();
    } on LearningRepositoryException {
      rethrow;
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        LearningRepositoryException(error.toString()),
        stackTrace,
      );
    }
  }

  Future<LearningLessonData?> getLesson({
    required String category,
    required String slug,
    required String locale,
  }) async {
    final client = _requireClient();
    try {
      var row = await _findLesson(client, category, slug, locale);
      if (row == null && locale != 'en') {
        row = await _findLesson(client, category, slug, 'en');
      }
      if (row == null) return null;

      final lesson = LearningLesson.fromJson(Map<String, dynamic>.from(row));
      final userId = await SupabaseGuestAuth(client).requireUserId();
      final progress = await client
          .from('learning_progress')
          .select('note, is_completed')
          .eq('user_id', userId)
          .eq('lesson_id', lesson.id)
          .maybeSingle();

      return LearningLessonData(
        lesson: lesson,
        note: progress?['note'] as String? ?? '',
        isCompleted: progress?['is_completed'] as bool? ?? false,
      );
    } on LearningRepositoryException {
      rethrow;
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        LearningRepositoryException(error.toString()),
        stackTrace,
      );
    }
  }

  Future<void> saveProgress({
    required LearningLesson lesson,
    required String note,
    required bool isCompleted,
  }) async {
    final client = _requireClient();
    try {
      final userId = await SupabaseGuestAuth(client).requireUserId();
      await client.from('learning_progress').upsert({
        'user_id': userId,
        'lesson_id': lesson.id,
        'note': note.trim(),
        'is_completed': isCompleted,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
    } on LearningRepositoryException {
      rethrow;
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
        LearningRepositoryException(error.toString()),
        stackTrace,
      );
    }
  }

  SupabaseClient _requireClient() {
    final client = _client;
    if (client == null) {
      throw const LearningRepositoryException(
        'Supabase is not configured for this application.',
      );
    }
    return client;
  }

  Future<List<Map<String, dynamic>>> _findLessons(
    SupabaseClient client,
    String category,
    String locale,
  ) async {
    final rows = await client
        .from('learning_lessons')
        .select(
          'id, slug, category, locale, title, summary, scripture_reference, '
          'content, questions',
        )
        .eq('category', category)
        .eq('locale', locale)
        .eq('is_published', true)
        .order('position');

    return List<Map<String, dynamic>>.from(rows);
  }

  Future<Map<String, dynamic>?> _findLesson(
    SupabaseClient client,
    String category,
    String slug,
    String locale,
  ) async {
    final row = await client
        .from('learning_lessons')
        .select(
          'id, slug, category, locale, title, summary, scripture_reference, '
          'content, questions',
        )
        .eq('category', category)
        .eq('slug', slug)
        .eq('locale', locale)
        .eq('is_published', true)
        .maybeSingle();

    return row == null ? null : Map<String, dynamic>.from(row);
  }
}
