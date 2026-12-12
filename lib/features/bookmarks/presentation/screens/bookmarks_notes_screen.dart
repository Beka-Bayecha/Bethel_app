import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../../../shared/widgets/bethel_app_bar.dart';
import '../../data/models/saved_devotional.dart';
import '../../data/repositories/bookmarks_repository.dart';
import '../providers/bookmarks_provider.dart';

class BookmarksNotesScreen extends ConsumerWidget {
  const BookmarksNotesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final savedItems = ref.watch(savedDevotionalsProvider);

    return Scaffold(
      appBar: BethelAppBar(
        title: l10n.bookmarksNotes,
        subtitle: l10n.personalStudyTools,
        showBackButton: true,
      ),
      body: savedItems.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _BookmarksMessage(
          icon: Icons.cloud_off_outlined,
          message: error.toString(),
          action: OutlinedButton.icon(
            onPressed: () => ref.invalidate(savedDevotionalsProvider),
            icon: const Icon(Icons.refresh_rounded),
            label: Text(l10n.tryAgain),
          ),
        ),
        data: (items) => items.isEmpty
            ? _BookmarksMessage(
                icon: Icons.bookmarks_outlined,
                message: l10n.noBookmarksOrNotes,
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                itemCount: items.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) => _SavedDevotionalCard(
                  key: ValueKey(items[index].devotional.id),
                  item: items[index],
                  l10n: l10n,
                ),
              ),
      ),
    );
  }
}

class _SavedDevotionalCard extends ConsumerStatefulWidget {
  const _SavedDevotionalCard({
    super.key,
    required this.item,
    required this.l10n,
  });

  final SavedDevotional item;
  final AppLocalizations l10n;

  @override
  ConsumerState<_SavedDevotionalCard> createState() =>
      _SavedDevotionalCardState();
}

class _SavedDevotionalCardState extends ConsumerState<_SavedDevotionalCard> {
  late final TextEditingController _noteController;
  late bool _isSaved;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(text: widget.item.reflectionNote);
    _isSaved = widget.item.isSaved;
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final devotional = widget.item.devotional;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(
                    Icons.menu_book_rounded,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        devotional.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        devotional.scriptureReference,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (widget.item.reflectionNote.isNotEmpty ||
                _noteController.text.isNotEmpty) ...[
              Text(
                widget.l10n.yourReflection,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(widget.item.reflectionNote),
              const SizedBox(height: 14),
            ],
            TextField(
              controller: _noteController,
              minLines: 2,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: widget.l10n.yourReflection,
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.4,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonalIcon(
                  onPressed: _isSaving ? null : _saveNote,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(widget.l10n.saveReflection),
                ),
                OutlinedButton.icon(
                  onPressed: _isSaving ? null : _toggleBookmark,
                  icon: Icon(
                    _isSaved
                        ? Icons.bookmark_remove_outlined
                        : Icons.bookmark_add_outlined,
                  ),
                  label: Text(
                    _isSaved
                        ? widget.l10n.removeSaved
                        : widget.l10n.saveForLater,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveNote() async {
    await _save(isSaved: _isSaved);
  }

  Future<void> _toggleBookmark() async {
    await _save(isSaved: !_isSaved);
  }

  Future<void> _save({required bool isSaved}) async {
    setState(() => _isSaving = true);
    try {
      await ref
          .read(bookmarksRepositoryProvider)
          .saveItem(
            item: widget.item,
            note: _noteController.text,
            isSaved: isSaved,
          );
      if (!mounted) return;
      setState(() => _isSaved = isSaved);
      ref.invalidate(savedDevotionalsProvider);
    } on BookmarksRepositoryException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }
}

class _BookmarksMessage extends StatelessWidget {
  const _BookmarksMessage({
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
