enum GrowthActivity { scripture, prayer, learning }

String growthDateKey(DateTime date) {
  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

class GrowthGoal {
  const GrowthGoal({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final bool isCompleted;

  GrowthGoal copyWith({bool? isCompleted}) {
    return GrowthGoal(
      id: id,
      title: title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  factory GrowthGoal.fromJson(Map<String, dynamic> json) {
    return GrowthGoal(
      id: json['id'] as String,
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'isCompleted': isCompleted,
  };
}

class GrowthJournalEntry {
  const GrowthJournalEntry({
    required this.id,
    required this.createdAt,
    required this.text,
  });

  final String id;
  final DateTime createdAt;
  final String text;

  factory GrowthJournalEntry.fromJson(Map<String, dynamic> json) {
    return GrowthJournalEntry(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      text: json['text'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'createdAt': createdAt.toIso8601String(),
    'text': text,
  };
}

class GrowthDay {
  GrowthDay({required this.dateKey, required Set<GrowthActivity> activities})
    : activities = Set.unmodifiable(activities);

  final String dateKey;
  final Set<GrowthActivity> activities;

  bool includes(GrowthActivity activity) => activities.contains(activity);

  factory GrowthDay.fromJson(Map<String, dynamic> json) {
    return GrowthDay(
      dateKey: json['dateKey'] as String,
      activities: (json['activities'] as List<dynamic>)
          .map((value) => GrowthActivity.values.byName(value as String))
          .toSet(),
    );
  }

  Map<String, dynamic> toJson() => {
    'dateKey': dateKey,
    'activities': activities.map((activity) => activity.name).toList(),
  };
}

class GrowthData {
  GrowthData({
    required List<GrowthGoal> goals,
    required List<GrowthJournalEntry> journalEntries,
    required List<GrowthDay> days,
  }) : goals = List.unmodifiable(goals),
       journalEntries = List.unmodifiable(journalEntries),
       days = List.unmodifiable(days);

  factory GrowthData.empty() {
    return GrowthData(
      goals: const [],
      journalEntries: const [],
      days: const [],
    );
  }

  final List<GrowthGoal> goals;
  final List<GrowthJournalEntry> journalEntries;
  final List<GrowthDay> days;

  GrowthData copyWith({
    List<GrowthGoal>? goals,
    List<GrowthJournalEntry>? journalEntries,
    List<GrowthDay>? days,
  }) {
    return GrowthData(
      goals: goals ?? this.goals,
      journalEntries: journalEntries ?? this.journalEntries,
      days: days ?? this.days,
    );
  }

  factory GrowthData.fromJson(Map<String, dynamic> json) {
    if (json['version'] != 1) {
      throw const FormatException('Unsupported growth data version');
    }

    return GrowthData(
      goals: (json['goals'] as List<dynamic>)
          .map(
            (value) =>
                GrowthGoal.fromJson(Map<String, dynamic>.from(value as Map)),
          )
          .toList(),
      journalEntries: (json['journalEntries'] as List<dynamic>)
          .map(
            (value) => GrowthJournalEntry.fromJson(
              Map<String, dynamic>.from(value as Map),
            ),
          )
          .toList(),
      days: (json['days'] as List<dynamic>)
          .map(
            (value) =>
                GrowthDay.fromJson(Map<String, dynamic>.from(value as Map)),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'version': 1,
    'goals': goals.map((goal) => goal.toJson()).toList(),
    'journalEntries': journalEntries.map((entry) => entry.toJson()).toList(),
    'days': days.map((day) => day.toJson()).toList(),
  };
}
