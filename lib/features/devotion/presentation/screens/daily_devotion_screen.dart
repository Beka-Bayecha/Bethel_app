import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../../../shared/widgets/bethel_app_bar.dart';
import '../../data/models/daily_devotional.dart';
import '../../data/repositories/devotion_repository.dart';
import '../providers/devotion_provider.dart';

class DailyDevotionScreen extends ConsumerWidget {
  const DailyDevotionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final devotion = ref.watch(dailyDevotionalProvider(locale));

    return Scaffold(
      appBar: BethelAppBar(
        title: l10n.dailyDevotion,
        subtitle: l10n.dailyDevotionDescription,
        showBackButton: true,
      ),
      body: devotion.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: _DevotionStatus(
            icon: Icons.cloud_off_outlined,
            message: error.toString(),
            action: OutlinedButton.icon(
              onPressed: () => ref.invalidate(dailyDevotionalProvider(locale)),
              icon: const Icon(Icons.refresh_rounded),
              label: Text(l10n.tryAgain),
            ),
          ),
        ),
        data: (pageData) => pageData == null
            ? _DevotionStatus(
                icon: Icons.menu_book_rounded,
                message: l10n.noDevotionalAvailable,
              )
            : _DevotionContent(
                key: ValueKey(pageData.devotional.id),
                pageData: pageData,
                l10n: l10n,
              ),
      ),
    );
  }
}

class _DevotionContent extends ConsumerStatefulWidget {
  const _DevotionContent({
    super.key,
    required this.pageData,
    required this.l10n,
  });

  final DailyDevotionPageData pageData;
  final AppLocalizations l10n;

  @override
  ConsumerState<_DevotionContent> createState() => _DevotionContentState();
}

class _DevotionContentState extends ConsumerState<_DevotionContent> {
  late final TextEditingController _reflectionController;
  late bool _isSaved;
  bool _isSavingReflection = false;
  bool _isSavingBookmark = false;

  @override
  void initState() {
    super.initState();
    _reflectionController = TextEditingController(
      text: widget.pageData.reflectionNote,
    );
    _isSaved = widget.pageData.isSaved;
  }

  @override
  void dispose() {
    _reflectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final devotional = widget.pageData.devotional;
    final date = MaterialLocalizations.of(context)
        .formatShortDate(devotional.publishedOn);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        _DevotionHero(
          date: date,
          title: devotional.title,
          scriptureLabel: widget.l10n.devotionScripture,
          scriptureReference: devotional.scriptureReference,
          isSaved: _isSaved,
          isSavingBookmark: _isSavingBookmark,
          saveLabel: widget.l10n.saveForLater,
          savedLabel: widget.l10n.savedForLater,
          removeSavedLabel: widget.l10n.removeSaved,
          onToggleSaved: _toggleSaved,
        ),
        const SizedBox(height: 18),
        _DevotionSectionCard(
          icon: Icons.auto_stories_rounded,
          accent: scheme.primary,
          title: widget.l10n.devotionReflection,
          content: devotional.reflection,
        ),
        const SizedBox(height: 12),
        _DevotionSectionCard(
          icon: Icons.spa_rounded,
          accent: scheme.secondary,
          title: widget.l10n.practicalApplication,
          content: devotional.application,
        ),
        if (devotional.questions.isNotEmpty) ...[
          const SizedBox(height: 20),
          _ReflectionQuestionsCard(
            title: widget.l10n.reflectionQuestions,
            questions: devotional.questions,
          ),
        ],
        const SizedBox(height: 20),
        _ReflectionNoteCard(
          controller: _reflectionController,
          title: widget.l10n.yourReflection,
          privateLabel: widget.l10n.privateByDefault,
          saveLabel: widget.l10n.saveReflection,
          isSaving: _isSavingReflection,
          onSave: _saveReflection,
        ),
      ],
    );
  }

  Future<void> _saveReflection() async {
    setState(() => _isSavingReflection = true);
    try {
      await ref
          .read(devotionRepositoryProvider)
          .saveUserState(
            pageData: widget.pageData,
            reflectionNote: _reflectionController.text,
            isSaved: _isSaved,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(widget.l10n.reflectionSaved)));
    } on DevotionRepositoryException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    } finally {
      if (mounted) setState(() => _isSavingReflection = false);
    }
  }

  Future<void> _toggleSaved() async {
    final nextValue = !_isSaved;
    setState(() => _isSavingBookmark = true);
    try {
      await ref
          .read(devotionRepositoryProvider)
          .saveUserState(
            pageData: widget.pageData,
            reflectionNote: _reflectionController.text,
            isSaved: nextValue,
          );
      if (!mounted) return;
      setState(() => _isSaved = nextValue);
    } on DevotionRepositoryException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    } finally {
      if (mounted) setState(() => _isSavingBookmark = false);
    }
  }
}

class _DevotionStatus extends StatelessWidget {
  const _DevotionStatus({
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

    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 42,
            backgroundColor: scheme.primaryContainer,
            child: Icon(icon, size: 38, color: scheme.primary),
          ),
          const SizedBox(height: 18),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    );
  }
}

class _DevotionHero extends StatelessWidget {
  const _DevotionHero({
    required this.date,
    required this.title,
    required this.scriptureLabel,
    required this.scriptureReference,
    required this.isSaved,
    required this.isSavingBookmark,
    required this.saveLabel,
    required this.savedLabel,
    required this.removeSavedLabel,
    required this.onToggleSaved,
  });

  final String date;
  final String title;
  final String scriptureLabel;
  final String scriptureReference;
  final bool isSaved;
  final bool isSavingBookmark;
  final String saveLabel;
  final String savedLabel;
  final String removeSavedLabel;
  final VoidCallback onToggleSaved;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withValues(alpha: 0.76),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              top: -34,
              right: -24,
              child: Icon(
                Icons.auto_awesome_rounded,
                size: 180,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            Positioned(
              bottom: 18,
              right: 24,
              child: Icon(
                Icons.menu_book_rounded,
                size: 58,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.wb_sunny_outlined,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          date,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      height: 1.18,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    scriptureLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.24),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.menu_book_outlined,
                          size: 18,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            scriptureReference,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Tooltip(
                    message: isSaved ? removeSavedLabel : saveLabel,
                    child: OutlinedButton.icon(
                      onPressed: isSavingBookmark ? null : onToggleSaved,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.white.withValues(alpha: 0.1),
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.55),
                        ),
                      ),
                      icon: isSavingBookmark
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Icon(
                              isSaved
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_outline_rounded,
                            ),
                      label: Text(isSaved ? savedLabel : saveLabel),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DevotionSectionCard extends StatelessWidget {
  const _DevotionSectionCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.content,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 23,
              backgroundColor: accent.withValues(alpha: 0.14),
              child: Icon(icon, color: accent),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(content, style: theme.textTheme.bodyLarge),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReflectionQuestionsCard extends StatelessWidget {
  const _ReflectionQuestionsCard({
    required this.title,
    required this.questions,
  });

  final String title;
  final List<String> questions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.forum_outlined, color: theme.colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            for (var index = 0; index < questions.length; index++) ...[
              if (index > 0) const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.55,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Text(
                        '${index + 1}',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          questions[index],
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ReflectionNoteCard extends StatelessWidget {
  const _ReflectionNoteCard({
    required this.controller,
    required this.title,
    required this.privateLabel,
    required this.saveLabel,
    required this.isSaving,
    required this.onSave,
  });

  final TextEditingController controller;
  final String title;
  final String privateLabel;
  final String saveLabel;
  final bool isSaving;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(
                    Icons.edit_note_rounded,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(
                            Icons.lock_outline_rounded,
                            size: 13,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              privateLabel,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              minLines: 4,
              maxLines: 8,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: title,
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.4,
                ),
                alignLabelWithHint: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide(
                    color: theme.colorScheme.outlineVariant.withValues(
                      alpha: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: isSaving ? null : onSave,
                icon: isSaving
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_outlined),
                label: Text(saveLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
