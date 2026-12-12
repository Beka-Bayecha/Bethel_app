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
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(error.toString(), textAlign: TextAlign.center),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () =>
                      ref.invalidate(dailyDevotionalProvider(locale)),
                  child: Text(l10n.tryAgain),
                ),
              ],
            ),
          ),
        ),
        data: (pageData) => pageData == null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    l10n.noDevotionalAvailable,
                    textAlign: TextAlign.center,
                  ),
                ),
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

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(date, style: Theme.of(context).textTheme.labelMedium),
                const SizedBox(height: 8),
                Text(
                  devotional.title,
                  style: Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.l10n.devotionScripture,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Text(
                  devotional.scriptureReference,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 20),
                _contentSection(
                  widget.l10n.devotionReflection,
                  devotional.reflection,
                ),
                const SizedBox(height: 18),
                _contentSection(
                  widget.l10n.practicalApplication,
                  devotional.application,
                ),
                if (devotional.questions.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  Text(
                    widget.l10n.reflectionQuestions,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  for (final question in devotional.questions)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.help_outline_rounded),
                      title: Text(question),
                    ),
                ],
                const SizedBox(height: 12),
                Tooltip(
                  message: _isSaved
                      ? widget.l10n.removeSaved
                      : widget.l10n.saveForLater,
                  child: OutlinedButton.icon(
                    onPressed: _isSavingBookmark ? null : _toggleSaved,
                    icon: Icon(
                      _isSaved ? Icons.bookmark : Icons.bookmark_outline,
                    ),
                    label: Text(
                      _isSaved
                          ? widget.l10n.savedForLater
                          : widget.l10n.saveForLater,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          widget.l10n.yourReflection,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _reflectionController,
          minLines: 4,
          maxLines: 8,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            hintText: widget.l10n.yourReflection,
            alignLabelWithHint: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: _isSavingReflection ? null : _saveReflection,
          icon: _isSavingReflection
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.save_outlined),
          label: Text(widget.l10n.saveReflection),
        ),
      ],
    );
  }

  Widget _contentSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        Text(content, style: Theme.of(context).textTheme.bodyLarge),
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
