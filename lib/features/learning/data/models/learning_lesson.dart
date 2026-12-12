class LearningLesson {
  const LearningLesson({
    required this.id,
    required this.slug,
    required this.category,
    required this.locale,
    required this.title,
    required this.summary,
    required this.scriptureReference,
    required this.content,
    required this.questions,
  });

  final String id;
  final String slug;
  final String category;
  final String locale;
  final String title;
  final String summary;
  final String scriptureReference;
  final String content;
  final List<String> questions;

  factory LearningLesson.fromJson(Map<String, dynamic> json) {
    return LearningLesson(
      id: json['id'] as String,
      slug: json['slug'] as String,
      category: json['category'] as String,
      locale: json['locale'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      scriptureReference: json['scripture_reference'] as String,
      content: json['content'] as String,
      questions: (json['questions'] as List<dynamic>).cast<String>(),
    );
  }
}

class LearningLessonData {
  const LearningLessonData({
    required this.lesson,
    required this.note,
    required this.isCompleted,
  });

  final LearningLesson lesson;
  final String note;
  final bool isCompleted;
}
