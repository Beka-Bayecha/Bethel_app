class DailyDevotional {
  const DailyDevotional({
    required this.id,
    required this.publishedOn,
    required this.locale,
    required this.title,
    required this.scriptureReference,
    required this.reflection,
    required this.application,
    required this.questions,
  });

  final String id;
  final DateTime publishedOn;
  final String locale;
  final String title;
  final String scriptureReference;
  final String reflection;
  final String application;
  final List<String> questions;

  factory DailyDevotional.fromJson(Map<String, dynamic> json) {
    return DailyDevotional(
      id: json['id'] as String,
      publishedOn: DateTime.parse(json['published_on'] as String),
      locale: json['locale'] as String,
      title: json['title'] as String,
      scriptureReference: json['scripture_reference'] as String,
      reflection: json['reflection'] as String,
      application: json['application'] as String,
      questions: (json['questions'] as List<dynamic>).cast<String>(),
    );
  }
}

class DailyDevotionPageData {
  const DailyDevotionPageData({
    required this.devotional,
    required this.reflectionNote,
    required this.isSaved,
  });

  final DailyDevotional devotional;
  final String reflectionNote;
  final bool isSaved;
}
