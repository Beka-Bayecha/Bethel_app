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

class GrowthReading {
  const GrowthReading({
    required this.id,
    required this.reference,
    this.isCompleted = false,
  });

  final String id;
  final String reference;
  final bool isCompleted;

  GrowthReading copyWith({bool? isCompleted}) {
    return GrowthReading(
      id: id,
      reference: reference,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  factory GrowthReading.fromJson(Map<String, dynamic> json) {
    return GrowthReading(
      id: json['id'] as String,
      reference: json['reference'] as String,
      isCompleted: json['isCompleted'] as bool,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'reference': reference,
    'isCompleted': isCompleted,
  };
}

class GrowthReadingPlan {
  GrowthReadingPlan({
    required this.id,
    required this.title,
    required List<GrowthReading> readings,
  }) : readings = List.unmodifiable(readings);

  final String id;
  final String title;
  final List<GrowthReading> readings;

  GrowthReadingPlan copyWith({List<GrowthReading>? readings}) {
    return GrowthReadingPlan(
      id: id,
      title: title,
      readings: readings ?? this.readings,
    );
  }

  factory GrowthReadingPlan.fromJson(Map<String, dynamic> json) {
    return GrowthReadingPlan(
      id: json['id'] as String,
      title: json['title'] as String,
      readings: (json['readings'] as List<dynamic>)
          .map(
            (value) =>
                GrowthReading.fromJson(Map<String, dynamic>.from(value as Map)),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'readings': readings.map((reading) => reading.toJson()).toList(),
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
    List<GrowthReadingPlan> readingPlans = const [],
    required List<GrowthDay> days,
    this.syncPending = false,
    this.syncError,
  }) : goals = List.unmodifiable(goals),
       journalEntries = List.unmodifiable(journalEntries),
       readingPlans = List.unmodifiable(readingPlans),
       days = List.unmodifiable(days);

  factory GrowthData.empty() {
    return GrowthData(
      goals: const [],
      journalEntries: const [],
      readingPlans: const [],
      days: const [],
    );
  }

  final List<GrowthGoal> goals;
  final List<GrowthJournalEntry> journalEntries;
  final List<GrowthReadingPlan> readingPlans;
  final List<GrowthDay> days;
  final bool syncPending;
  final String? syncError;

  GrowthData copyWith({
    List<GrowthGoal>? goals,
    List<GrowthJournalEntry>? journalEntries,
    List<GrowthReadingPlan>? readingPlans,
    List<GrowthDay>? days,
    bool? syncPending,
    String? syncError,
  }) {
    return GrowthData(
      goals: goals ?? this.goals,
      journalEntries: journalEntries ?? this.journalEntries,
      readingPlans: readingPlans ?? this.readingPlans,
      days: days ?? this.days,
      syncPending: syncPending ?? this.syncPending,
      syncError: syncError ?? this.syncError,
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
      readingPlans: (json['readingPlans'] as List<dynamic>? ?? [])
          .map(
            (value) => GrowthReadingPlan.fromJson(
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
    'readingPlans': readingPlans.map((plan) => plan.toJson()).toList(),
    'days': days.map((day) => day.toJson()).toList(),
  };
}
