import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../../../shared/widgets/bethel_app_bar.dart';
import '../../data/models/growth_data.dart';
import '../../data/repositories/growth_repository.dart';
import '../providers/growth_provider.dart';

class GrowthScreen extends ConsumerWidget {
  const GrowthScreen({super.key, this.showReadingPlansOnly = false});

  final bool showReadingPlansOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final growth = ref.watch(growthProvider);

    return Scaffold(
      appBar: BethelAppBar(
        title: showReadingPlansOnly ? l10n.readingPlans : l10n.spiritualGrowth,
        subtitle: showReadingPlansOnly
            ? l10n.readingPlansDescription
            : l10n.growthSubtitle,
        showBackButton: true,
      ),
      body: growth.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.growthLoadError, textAlign: TextAlign.center),
                if (error is GrowthRepositoryException)
                  Text(error.cause.toString(), textAlign: TextAlign.center),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => ref.invalidate(growthProvider),
                  child: Text(l10n.tryAgain),
                ),
              ],
            ),
          ),
        ),
        data: (data) => _GrowthContent(
          data: data,
          l10n: l10n,
          showReadingPlansOnly: showReadingPlansOnly,
        ),
      ),
    );
  }
}

class _GrowthContent extends ConsumerWidget {
  const _GrowthContent({
    required this.data,
    required this.l10n,
    required this.showReadingPlansOnly,
  });

  final GrowthData data;
  final AppLocalizations l10n;
  final bool showReadingPlansOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (showReadingPlansOnly) return _readingPlansPage(context, ref);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.lock_outline),
            title: Text(l10n.growthPrivacyNotice),
          ),
        ),
        if (data.syncPending) ...[
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.sync_problem_outlined),
              title: Text(l10n.growthSyncPending),
              subtitle: data.syncError == null || data.syncError!.isEmpty
                  ? null
                  : Text(data.syncError!),
              trailing: TextButton(
                onPressed: () => _runAction(
                  context,
                  () => ref.read(growthProvider.notifier).retrySync(),
                ),
                child: Text(l10n.retrySync),
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        _sectionTitle(context, l10n.todaysRhythms),
        for (final activity in GrowthActivity.values)
          _activityTile(context, ref, activity),
        const SizedBox(height: 12),
        _sectionTitle(
          context,
          l10n.personalGoals,
          action: TextButton.icon(
            onPressed: () => _addGoal(context, ref),
            icon: const Icon(Icons.add),
            label: Text(l10n.addGoal),
          ),
        ),
        if (data.goals.isEmpty)
          _emptyCard(l10n.noGoalsYet)
        else
          for (final goal in data.goals) _goalTile(context, ref, goal),
        const SizedBox(height: 12),
        _sectionTitle(
          context,
          l10n.readingPlans,
          action: TextButton.icon(
            onPressed: () => _addReadingPlan(context, ref),
            icon: const Icon(Icons.add),
            label: Text(l10n.addReadingPlan),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.menu_book_outlined),
            title: Text(l10n.readingPlanReferenceNotice),
          ),
        ),
        const SizedBox(height: 8),
        if (data.readingPlans.isEmpty)
          _emptyCard(l10n.noReadingPlansYet)
        else
          for (final plan in data.readingPlans)
            _readingPlanTile(context, ref, plan),
        const SizedBox(height: 12),
        _sectionTitle(
          context,
          l10n.reflectionJournal,
          action: TextButton.icon(
            onPressed: () => _addReflection(context, ref),
            icon: const Icon(Icons.add),
            label: Text(l10n.addReflection),
          ),
        ),
        if (data.journalEntries.isEmpty)
          _emptyCard(l10n.noReflectionsYet)
        else
          for (final entry in data.journalEntries)
            _journalTile(context, ref, entry),
        const SizedBox(height: 12),
        _sectionTitle(context, l10n.activitySummaryTitle),
        _activityReport(context, data),
        const SizedBox(height: 12),
        Text(
          l10n.growthProgressNotice,
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _readingPlansPage(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.menu_book_outlined),
            title: Text(l10n.readingPlanReferenceNotice),
          ),
        ),
        const SizedBox(height: 16),
        _sectionTitle(
          context,
          l10n.readingPlans,
          action: TextButton.icon(
            onPressed: () => _addReadingPlan(context, ref),
            icon: const Icon(Icons.add),
            label: Text(l10n.addReadingPlan),
          ),
        ),
        if (data.readingPlans.isEmpty)
          _emptyCard(l10n.noReadingPlansYet)
        else
          for (final plan in data.readingPlans)
            _readingPlanTile(context, ref, plan),
      ],
    );
  }

  Widget _activityReport(BuildContext context, GrowthData data) {
    final today = growthDateKey(DateTime.now());
    final startDate = growthDateKey(
      DateTime.now().subtract(const Duration(days: 29)),
    );
    final days =
        data.days
            .where(
              (day) =>
                  day.dateKey.compareTo(startDate) >= 0 &&
                  day.dateKey.compareTo(today) <= 0,
            )
            .toList()
          ..sort((a, b) => b.dateKey.compareTo(a.dateKey));

    return Column(
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.event_available_outlined),
            title: Text(l10n.activityDaysSummary(days.length)),
          ),
        ),
        if (days.isEmpty)
          _emptyCard(l10n.noActivityRecorded)
        else
          for (final day in days) _dayTile(context, day),
      ],
    );
  }

  Widget _sectionTitle(BuildContext context, String title, {Widget? action}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 0, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          ?action,
        ],
      ),
    );
  }

  Widget _activityTile(
    BuildContext context,
    WidgetRef ref,
    GrowthActivity activity,
  ) {
    final today = growthDateKey(DateTime.now());
    final day = data.days.where((item) => item.dateKey == today);
    final checked = day.isNotEmpty && day.first.includes(activity);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: CheckboxListTile(
        value: checked,
        title: Text(_activityName(activity)),
        onChanged: (value) => _runAction(
          context,
          () => ref
              .read(growthProvider.notifier)
              .setActivity(activity, value ?? false),
        ),
      ),
    );
  }

  Widget _goalTile(BuildContext context, WidgetRef ref, GrowthGoal goal) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: CheckboxListTile(
        value: goal.isCompleted,
        title: Text(
          goal.title,
          style: goal.isCompleted
              ? const TextStyle(decoration: TextDecoration.lineThrough)
              : null,
        ),
        subtitle: goal.isCompleted ? Text(l10n.goalCompleted) : null,
        onChanged: (_) => _runAction(
          context,
          () => ref.read(growthProvider.notifier).toggleGoal(goal.id),
        ),
        secondary: IconButton(
          tooltip: l10n.delete,
          onPressed: () async {
            final confirmed = await _confirmDelete(context);
            if (!confirmed || !context.mounted) return;
            await _runAction(
              context,
              () => ref.read(growthProvider.notifier).deleteGoal(goal.id),
            );
          },
          icon: const Icon(Icons.delete_outline),
        ),
      ),
    );
  }

  Widget _readingPlanTile(
    BuildContext context,
    WidgetRef ref,
    GrowthReadingPlan plan,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                plan.title,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              trailing: IconButton(
                tooltip: l10n.delete,
                onPressed: () async {
                  final confirmed = await _confirmDelete(context);
                  if (!confirmed || !context.mounted) return;
                  await _runAction(
                    context,
                    () => ref
                        .read(growthProvider.notifier)
                        .deleteReadingPlan(plan.id),
                  );
                },
                icon: const Icon(Icons.delete_outline),
              ),
            ),
            for (final reading in plan.readings)
              CheckboxListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                value: reading.isCompleted,
                title: Text(reading.reference),
                onChanged: (_) => _runAction(
                  context,
                  () => ref
                      .read(growthProvider.notifier)
                      .toggleReading(plan.id, reading.id),
                ),
                secondary: IconButton(
                  tooltip: l10n.delete,
                  onPressed: () async {
                    final confirmed = await _confirmDelete(context);
                    if (!confirmed || !context.mounted) return;
                    await _runAction(
                      context,
                      () => ref
                          .read(growthProvider.notifier)
                          .deleteReading(plan.id, reading.id),
                    );
                  },
                  icon: const Icon(Icons.remove_circle_outline),
                ),
              ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: () => _addReading(context, ref, plan),
                icon: const Icon(Icons.add),
                label: Text(l10n.addReading),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _journalTile(
    BuildContext context,
    WidgetRef ref,
    GrowthJournalEntry entry,
  ) {
    final date = MaterialLocalizations.of(context)
        .formatShortDate(entry.createdAt.toLocal());

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(date, style: Theme.of(context).textTheme.labelSmall),
                  const SizedBox(height: 6),
                  Text(entry.text),
                ],
              ),
            ),
            IconButton(
              tooltip: l10n.delete,
              onPressed: () async {
                final confirmed = await _confirmDelete(context);
                if (!confirmed || !context.mounted) return;
                await _runAction(
                  context,
                  () => ref
                      .read(growthProvider.notifier)
                      .deleteJournalEntry(entry.id),
                );
              },
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dayTile(BuildContext context, GrowthDay day) {
    final date = MaterialLocalizations.of(context)
        .formatShortDate(DateTime.parse(day.dateKey));
    final activities = GrowthActivity.values
        .where(day.includes)
        .map(_activityName)
        .join(' · ');

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.event_note_outlined),
        title: Text(date),
        subtitle: Text(activities),
      ),
    );
  }

  Widget _emptyCard(String message) {
    return Card(
      child: Padding(padding: const EdgeInsets.all(16), child: Text(message)),
    );
  }

  String _activityName(GrowthActivity activity) {
    return switch (activity) {
      GrowthActivity.scripture => l10n.scriptureReading,
      GrowthActivity.prayer => l10n.prayerTime,
      GrowthActivity.learning => l10n.learningTime,
    };
  }

  Future<void> _addGoal(BuildContext context, WidgetRef ref) async {
    final title = await _showTextDialog(
      context,
      title: l10n.addGoal,
      label: l10n.goalTitle,
      multiline: false,
    );
    if (title == null || !context.mounted) return;

    await _runAction(
      context,
      () => ref.read(growthProvider.notifier).addGoal(title),
    );
  }

  Future<void> _addReadingPlan(BuildContext context, WidgetRef ref) async {
    final plan = await showDialog<(String, String)>(
      context: context,
      builder: (context) => _ReadingPlanDialog(
        title: l10n.addReadingPlan,
        planLabel: l10n.readingPlanTitle,
        referenceLabel: l10n.passageReference,
        saveLabel: l10n.save,
        cancelLabel: l10n.cancel,
      ),
    );
    if (plan == null || !context.mounted) return;

    await _runAction(
      context,
      () => ref.read(growthProvider.notifier).addReadingPlan(plan.$1, plan.$2),
    );
  }

  Future<void> _addReading(
    BuildContext context,
    WidgetRef ref,
    GrowthReadingPlan plan,
  ) async {
    final reference = await _showTextDialog(
      context,
      title: l10n.addReading,
      label: l10n.passageReference,
      multiline: false,
    );
    if (reference == null || !context.mounted) return;

    await _runAction(
      context,
      () => ref.read(growthProvider.notifier).addReading(plan.id, reference),
    );
  }

  Future<void> _addReflection(BuildContext context, WidgetRef ref) async {
    final text = await _showTextDialog(
      context,
      title: l10n.addReflection,
      label: l10n.writeReflection,
      multiline: true,
    );
    if (text == null || !context.mounted) return;

    await _runAction(
      context,
      () => ref.read(growthProvider.notifier).addJournalEntry(text),
    );
  }

  Future<String?> _showTextDialog(
    BuildContext context, {
    required String title,
    required String label,
    required bool multiline,
  }) {
    return showDialog<String>(
      context: context,
      builder: (context) => _TextEntryDialog(
        title: title,
        label: label,
        saveLabel: l10n.save,
        cancelLabel: l10n.cancel,
        multiline: multiline,
      ),
    );
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            content: Text(l10n.confirmDelete),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(l10n.delete),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _runAction(
    BuildContext context,
    Future<void> Function() action,
  ) async {
    try {
      await action();
    } on GrowthRepositoryException catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error.locallySaved
                ? l10n.growthSyncPending
                : l10n.growthStorageError,
          ),
        ),
      );
    }
  }
}

class _TextEntryDialog extends StatefulWidget {
  const _TextEntryDialog({
    required this.title,
    required this.label,
    required this.saveLabel,
    required this.cancelLabel,
    required this.multiline,
  });

  final String title;
  final String label;
  final String saveLabel;
  final String cancelLabel;
  final bool multiline;

  @override
  State<_TextEntryDialog> createState() => _TextEntryDialogState();
}

class _TextEntryDialogState extends State<_TextEntryDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: widget.multiline ? 6 : 1,
        decoration: InputDecoration(labelText: widget.label),
        onChanged: (_) => setState(() {}),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(widget.cancelLabel),
        ),
        FilledButton(
          onPressed: _controller.text.trim().isEmpty
              ? null
              : () => Navigator.pop(context, _controller.text.trim()),
          child: Text(widget.saveLabel),
        ),
      ],
    );
  }
}

class _ReadingPlanDialog extends StatefulWidget {
  const _ReadingPlanDialog({
    required this.title,
    required this.planLabel,
    required this.referenceLabel,
    required this.saveLabel,
    required this.cancelLabel,
  });

  final String title;
  final String planLabel;
  final String referenceLabel;
  final String saveLabel;
  final String cancelLabel;

  @override
  State<_ReadingPlanDialog> createState() => _ReadingPlanDialogState();
}

class _ReadingPlanDialogState extends State<_ReadingPlanDialog> {
  late final TextEditingController _planController;
  late final TextEditingController _referenceController;

  @override
  void initState() {
    super.initState();
    _planController = TextEditingController();
    _referenceController = TextEditingController();
  }

  @override
  void dispose() {
    _planController.dispose();
    _referenceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _planController,
            autofocus: true,
            decoration: InputDecoration(labelText: widget.planLabel),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _referenceController,
            decoration: InputDecoration(labelText: widget.referenceLabel),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(widget.cancelLabel),
        ),
        FilledButton(
          onPressed:
              _planController.text.trim().isEmpty ||
                  _referenceController.text.trim().isEmpty
              ? null
              : () => Navigator.pop(context, (
                  _planController.text.trim(),
                  _referenceController.text.trim(),
                )),
          child: Text(widget.saveLabel),
        ),
      ],
    );
  }
}
