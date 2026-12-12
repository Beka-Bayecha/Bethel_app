import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/supabase_client_provider.dart';
import '../../data/models/growth_data.dart';
import '../../data/repositories/growth_repository.dart';

final growthRepositoryProvider = Provider<GrowthRepository>((ref) {
  return GrowthRepository(supabaseClient: ref.watch(supabaseClientProvider));
});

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

  Future<void> addReadingPlan(String title, String firstReference) async {
    final trimmedTitle = title.trim();
    final trimmedReference = firstReference.trim();
    if (trimmedTitle.isEmpty || trimmedReference.isEmpty) {
      throw ArgumentError('A plan name and passage reference are required');
    }

    final id = DateTime.now().toUtc().microsecondsSinceEpoch.toString();
    final plan = GrowthReadingPlan(
      id: 'plan-$id',
      title: trimmedTitle,
      readings: [GrowthReading(id: 'reading-$id', reference: trimmedReference)],
    );
    final data = state.requireValue;
    await _save(data.copyWith(readingPlans: [plan, ...data.readingPlans]));
  }

  Future<void> addReading(String planId, String reference) async {
    final trimmedReference = reference.trim();
    if (trimmedReference.isEmpty) {
      throw ArgumentError.value(
        reference,
        'reference',
        'Passage reference cannot be empty',
      );
    }

    final id = DateTime.now().toUtc().microsecondsSinceEpoch.toString();
    final data = state.requireValue;
    await _save(
      _updatePlan(
        data,
        planId,
        (plan) => plan.copyWith(
          readings: [
            GrowthReading(id: 'reading-$id', reference: trimmedReference),
            ...plan.readings,
          ],
        ),
      ),
    );
  }

  Future<void> toggleReading(String planId, String readingId) async {
    final data = state.requireValue;
    await _save(
      _updatePlan(
        data,
        planId,
        (plan) => plan.copyWith(
          readings: plan.readings
              .map(
                (reading) => reading.id == readingId
                    ? reading.copyWith(isCompleted: !reading.isCompleted)
                    : reading,
              )
              .toList(),
        ),
      ),
    );
  }

  Future<void> deleteReading(String planId, String readingId) async {
    final data = state.requireValue;
    await _save(
      _updatePlan(
        data,
        planId,
        (plan) => plan.copyWith(
          readings: plan.readings
              .where((reading) => reading.id != readingId)
              .toList(),
        ),
      ),
    );
  }

  Future<void> deleteReadingPlan(String id) async {
    final data = state.requireValue;
    await _save(
      data.copyWith(
        readingPlans: data.readingPlans.where((plan) => plan.id != id).toList(),
      ),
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

  Future<void> retrySync() async {
    final data = state.requireValue;
    await _save(data);
  }

  Future<void> _save(GrowthData data) async {
    try {
      await _repository.save(data);
      state = AsyncData(data.copyWith(syncPending: false, syncError: ''));
    } on GrowthRepositoryException catch (error) {
      if (error.locallySaved) {
        state = AsyncData(
          data.copyWith(syncPending: true, syncError: error.toString()),
        );
      }
      rethrow;
    }
  }

  GrowthData _updatePlan(
    GrowthData data,
    String id,
    GrowthReadingPlan Function(GrowthReadingPlan plan) update,
  ) {
    final index = data.readingPlans.indexWhere((plan) => plan.id == id);
    if (index < 0) {
      throw ArgumentError.value(id, 'id', 'Reading plan was not found');
    }

    final plans = [...data.readingPlans];
    plans[index] = update(plans[index]);
    return data.copyWith(readingPlans: plans);
  }
}
