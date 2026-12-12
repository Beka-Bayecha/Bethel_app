import '../../../devotion/data/models/daily_devotional.dart';

class SavedDevotional {
  const SavedDevotional({
    required this.devotional,
    required this.reflectionNote,
    required this.isSaved,
  });

  final DailyDevotional devotional;
  final String reflectionNote;
  final bool isSaved;
}
