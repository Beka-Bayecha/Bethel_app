import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../../../shared/widgets/bethel_app_bar.dart';
import '../../data/models/learning_lesson.dart';
import '../../data/repositories/learning_repository.dart';
import '../providers/learning_provider.dart';

class LearningHubScreen extends ConsumerWidget {
  const LearningHubScreen({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final lessons = ref.watch(learningLessonsProvider((category, locale)));
    final title = _categoryTitle(l10n, category);
    final subtitle = _categoryDescription(l10n, category);

    return Scaffold(
      appBar: BethelAppBar(
        title: title,
        subtitle: subtitle,
        showBackButton: true,
      ),
      body: lessons.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _LearningMessage(
          icon: Icons.cloud_off_outlined,
          message: error.toString(),
          action: OutlinedButton.icon(
            onPressed: () =>
                ref.invalidate(learningLessonsProvider((category, locale))),
            icon: const Icon(Icons.refresh_rounded),
            label: Text(l10n.tryAgain),
          ),
        ),
        data: (items) => items.isEmpty
            ? _LearningMessage(
                icon: Icons.school_outlined,
                message: l10n.noLearningContent,
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                children: [
                  for (final lesson in items) ...[
                    _LessonListCard(
                      lesson: lesson,
                      onTap: () => context.push(
                        '/learning/$category/${Uri.encodeComponent(lesson.slug)}',
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
      ),
    );
  }
}

class LearningLessonScreen extends ConsumerWidget {
  const LearningLessonScreen({
    super.key,
    required this.category,
    required this.slug,
  });

  final String category;
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final data = ref.watch(learningLessonProvider((category, slug, locale)));

    return Scaffold(
      appBar: BethelAppBar(
        title: _categoryTitle(l10n, category),
        subtitle: _categoryDescription(l10n, category),
        showBackButton: true,
      ),
      body: data.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _LearningMessage(
          icon: Icons.cloud_off_outlined,
          message: error.toString(),
          action: OutlinedButton.icon(
            onPressed: () => ref.invalidate(
              learningLessonProvider((category, slug, locale)),
            ),
            icon: const Icon(Icons.refresh_rounded),
            label: Text(l10n.tryAgain),
          ),
        ),
        data: (lessonData) => lessonData == null
            ? _LearningMessage(
                icon: Icons.menu_book_outlined,
                message: l10n.lessonNotFound,
              )
            : _LearningLessonContent(
                key: ValueKey(lessonData.lesson.id),
                lessonData: lessonData,
                l10n: l10n,
              ),
      ),
    );
  }
}

class _LessonListCard extends StatelessWidget {
  const _LessonListCard({required this.lesson, required this.onTap});

  final LearningLesson lesson;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final icon = lesson.category == 'bible_study'
        ? Icons.menu_book_rounded
        : Icons.favorite_outline_rounded;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Icon(icon, color: theme.colorScheme.primary),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                lesson.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                lesson.summary,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  lesson.scriptureReference,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSecondaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LearningLessonContent extends ConsumerStatefulWidget {
  const _LearningLessonContent({
    super.key,
    required this.lessonData,
    required this.l10n,
  });

  final LearningLessonData lessonData;
  final AppLocalizations l10n;

  @override
  ConsumerState<_LearningLessonContent> createState() =>
      _LearningLessonContentState();
}

class _LearningLessonContentState
    extends ConsumerState<_LearningLessonContent> {
  late final TextEditingController _noteController;
  late bool _isCompleted;
  bool _isSavingNote = false;
  bool _isSavingCompletion = false;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(text: widget.lessonData.note);
    _isCompleted = widget.lessonData.isCompleted;
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lessonData.lesson;
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                theme.colorScheme.primary,
                theme.colorScheme.primary.withValues(alpha: 0.78),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(26),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.auto_stories_rounded,
                color: Colors.white,
                size: 30,
              ),
              const SizedBox(height: 16),
              Text(
                lesson.title,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                lesson.scriptureReference,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: SelectableText(
              lesson.content,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
            ),
          ),
        ),
        if (lesson.questions.isNotEmpty) ...[
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.l10n.reflectionQuestions,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (var index = 0; index < lesson.questions.length; index++)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        radius: 15,
                        backgroundColor: theme.colorScheme.primaryContainer,
                        child: Text('${index + 1}'),
                      ),
                      title: Text(lesson.questions[index]),
                    ),
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.l10n.studyNotes,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _noteController,
                  minLines: 3,
                  maxLines: 7,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: widget.l10n.studyNotes,
                    filled: true,
                    fillColor: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.4),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _isSavingNote ? null : _saveNote,
                    icon: _isSavingNote
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.save_outlined),
                    label: Text(widget.l10n.saveStudyNotes),
                  ),
                ),
                const Divider(height: 24),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _isCompleted,
                  title: Text(
                    _isCompleted
                        ? widget.l10n.lessonCompleted
                        : widget.l10n.markLessonComplete,
                  ),
                  onChanged: _isSavingCompletion
                      ? null
                      : (_) => _toggleCompletion(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _saveNote() async {
    setState(() => _isSavingNote = true);
    try {
      await ref
          .read(learningRepositoryProvider)
          .saveProgress(
            lesson: widget.lessonData.lesson,
            note: _noteController.text,
            isCompleted: _isCompleted,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(widget.l10n.studyNotesSaved)));
    } on LearningRepositoryException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    } finally {
      if (mounted) setState(() => _isSavingNote = false);
    }
  }

  Future<void> _toggleCompletion() async {
    final nextValue = !_isCompleted;
    setState(() => _isSavingCompletion = true);
    try {
      await ref
          .read(learningRepositoryProvider)
          .saveProgress(
            lesson: widget.lessonData.lesson,
            note: _noteController.text,
            isCompleted: nextValue,
          );
      if (!mounted) return;
      setState(() => _isCompleted = nextValue);
    } on LearningRepositoryException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    } finally {
      if (mounted) setState(() => _isSavingCompletion = false);
    }
  }
}

class _LearningMessage extends StatelessWidget {
  const _LearningMessage({
    required this.icon,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: scheme.primaryContainer,
              child: Icon(icon, size: 36, color: scheme.primary),
            ),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            if (action != null) ...[const SizedBox(height: 14), action!],
          ],
        ),
      ),
    );
  }
}

String _categoryTitle(AppLocalizations l10n, String category) {
  return switch (category) {
    'bible_study' => l10n.bibleStudy,
    'christian_living' => l10n.christianLiving,
    _ => l10n.learningTime,
  };
}

String _categoryDescription(AppLocalizations l10n, String category) {
  return switch (category) {
    'bible_study' => l10n.bibleStudyDescription,
    'christian_living' => l10n.christianLivingDescription,
    _ => l10n.learningTime,
  };
}
