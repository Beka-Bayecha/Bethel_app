import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/supabase_client_provider.dart';
import '../../data/models/learning_lesson.dart';
import '../../data/repositories/learning_repository.dart';

typedef LearningListQuery = (String category, String locale);
typedef LearningLessonQuery = (String category, String slug, String locale);

final learningRepositoryProvider = Provider<LearningRepository>((ref) {
  return LearningRepository(ref.watch(supabaseClientProvider));
});

final learningLessonsProvider =
    FutureProvider.family<List<LearningLesson>, LearningListQuery>((
      ref,
      query,
    ) {
      return ref
          .watch(learningRepositoryProvider)
          .getLessons(category: query.$1, locale: query.$2);
    });

final learningLessonProvider =
    FutureProvider.family<LearningLessonData?, LearningLessonQuery>((
      ref,
      query,
    ) {
      return ref
          .watch(learningRepositoryProvider)
          .getLesson(category: query.$1, slug: query.$2, locale: query.$3);
    });
