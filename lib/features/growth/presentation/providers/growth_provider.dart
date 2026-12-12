import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/growth_data.dart';
import '../../data/repositories/growth_repository.dart';

final growthRepositoryProvider = Provider<GrowthRepository>(
  (ref) => GrowthRepository(),
);

final growthProvider = AsyncNotifierProvider<GrowthController, GrowthData>(
  GrowthController.new,
);

class GrowthController extends AsyncNotifier<GrowthData> {
  late GrowthRepository _repository;

  @override
  Future<GrowthData> build() {
    _repository = ref.watch(growthRepositoryProvider);
    return _repository.load();
  }

  Future<void> addGoal(String title) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Goal cannot be empty');
    }

    final data = state.requireValue;
    final goal = GrowthGoal(
      id: DateTime.now().toUtc().microsecondsSinceEpoch.toString(),
      title: trimmedTitle,
    );
    await _save(data.copyWith(goals: [goal, ...data.goals]));
  }

  Future<void> toggleGoal(String id) async {
    final data = state.requireValue;
    final goals = data.goals.map((goal) {
      return goal.id == id
          ? goal.copyWith(isCompleted: !goal.isCompleted)
          : goal;
    }).toList();
    await _save(data.copyWith(goals: goals));
  }

  Future<void> deleteGoal(String id) async {
    final data = state.requireValue;
    await _save(
      data.copyWith(goals: data.goals.where((goal) => goal.id != id).toList()),
    );
  }

  Future<void> addJournalEntry(String text) async {
    final trimmedText = text.trim();
    if (trimmedText.isEmpty) {
      throw ArgumentError.value(text, 'text', 'Reflection cannot be empty');
    }

    final now = DateTime.now().toUtc();
    final data = state.requireValue;
    final entry = GrowthJournalEntry(
      id: now.microsecondsSinceEpoch.toString(),
      createdAt: now,
      text: trimmedText,
    );
    await _save(data.copyWith(journalEntries: [entry, ...data.journalEntries]));
  }

  Future<void> deleteJournalEntry(String id) async {
    final data = state.requireValue;
    await _save(
      data.copyWith(
        journalEntries: data.journalEntries
            .where((entry) => entry.id != id)
            .toList(),
      ),
    );
  }

  Future<void> setActivity(GrowthActivity activity, bool completed) async {
    final data = state.requireValue;
    final dateKey = growthDateKey(DateTime.now());
    final existing = data.days.where((day) => day.dateKey == dateKey);
    final activities = existing.isEmpty
        ? <GrowthActivity>{}
        : {...existing.first.activities};

    if (completed) {
      activities.add(activity);
    } else {
      activities.remove(activity);
    }

    final days = data.days.where((day) => day.dateKey != dateKey).toList();
    if (activities.isNotEmpty) {
      days.add(GrowthDay(dateKey: dateKey, activities: activities));
    }
    days.sort((a, b) => b.dateKey.compareTo(a.dateKey));

    await _save(data.copyWith(days: days));
  }

  Future<void> _save(GrowthData data) async {
    await _repository.save(data);
    state = AsyncData(data);
  }
}
