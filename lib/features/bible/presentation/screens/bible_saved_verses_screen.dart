import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../data/models/bible_translation.dart';
import '../../data/models/bible_user_data.dart';
import '../bible_error_message.dart';
import '../providers/bible_providers.dart';
import 'bible_reader_screen.dart';

class BibleSavedVersesScreen extends ConsumerWidget {
  const BibleSavedVersesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final data = ref.watch(bibleUserDataProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.bookmarksNotes)),
      body: data.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              bibleErrorMessage(l10n, error, fallback: l10n.bibleLoadError),
            ),
          ),
        ),
        data: (userData) {
          final annotations = userData.annotations.values.toList()
            ..sort((a, b) => a.key.compareTo(b.key));
          if (annotations.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Text(l10n.noBibleSavedVerses),
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            itemCount: annotations.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final annotation = annotations[index];
              return Card(
                child: ListTile(
                  onTap: () => _openVerse(context, ref, annotation),
                  title: Text(
                    '${annotation.bookUsfm} ${annotation.chapter}:'
                    '${annotation.verse} · ${annotation.translationId}',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: annotation.note.trim().isEmpty
                      ? null
                      : Text(
                          annotation.note,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                  leading: CircleAvatar(
                    child: Icon(
                      annotation.isBookmarked
                          ? Icons.bookmark_rounded
                          : annotation.highlightColor != null
                          ? Icons.format_paint_rounded
                          : Icons.edit_note_rounded,
                    ),
                  ),
                  trailing: IconButton(
                    tooltip: l10n.removeAnnotation,
                    onPressed: () =>
                        _removeAnnotation(context, ref, annotation),
                    icon: const Icon(Icons.delete_outline_rounded),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _openVerse(
    BuildContext context,
    WidgetRef ref,
    BibleVerseAnnotation annotation,
  ) async {
    try {
      final repository = ref.read(bibleRepositoryProvider);
      final books = await repository.getBooks(
        translationId: annotation.translationId,
      );
      final book = books.firstWhere((item) => item.usfm == annotation.bookUsfm);
      final translation = BibleTranslation.localTranslations.firstWhere(
        (item) => item.id == annotation.translationId,
      );
      if (!context.mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => BibleReaderScreen(
            translation: translation,
            book: book,
            chapterNumber: annotation.chapter,
          ),
        ),
      );
    } on Exception catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            bibleErrorMessage(
              AppLocalizations.of(context),
              error,
              fallback: AppLocalizations.of(context).bibleLoadError,
            ),
          ),
        ),
      );
    }
  }

  Future<void> _removeAnnotation(
    BuildContext context,
    WidgetRef ref,
    BibleVerseAnnotation annotation,
  ) async {
    try {
      await ref
          .read(bibleUserDataProvider.notifier)
          .updateVerse(
            translationId: annotation.translationId,
            bookUsfm: annotation.bookUsfm,
            chapter: annotation.chapter,
            verse: annotation.verse,
            isBookmarked: false,
            clearHighlight: true,
            note: '',
          );
    } on Exception catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    }
  }
}
