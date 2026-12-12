import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/widgets/bethel_app_bar.dart';
import '../data/models/bible_translation.dart';
import '../data/models/bible_user_data.dart';
import 'bible_error_message.dart';
import 'providers/bible_providers.dart';
import 'screens/bible_saved_verses_screen.dart';
import 'screens/bible_search_screen.dart';
import 'screens/bible_translations_screen.dart';
import 'screens/bible_reader_screen.dart';

class BibleScreen extends ConsumerWidget {
  const BibleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final userDataState = ref.watch(bibleUserDataProvider);
    final userData = userDataState.asData?.value;
    final latestRead = userData?.readingHistory.isNotEmpty == true
        ? userData!.readingHistory.first
        : null;

    return Scaffold(
      appBar: BethelAppBar(title: l10n.bible, subtitle: l10n.bibleSubtitle),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Theme.of(context)
                        .colorScheme
                        .primaryContainer,
                    child: Icon(
                      Icons.menu_book_rounded,
                      size: 28,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.exploreWord,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  Text(l10n.chooseTranslationDescription),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const BibleTranslationsScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.menu_book_rounded),
                      label: Text(l10n.browseTranslations),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (latestRead != null) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.play_arrow_rounded),
                ),
                title: Text(l10n.latestRead),
                subtitle: Text(
                  '${latestRead.bookUsfm} ${latestRead.chapter} · '
                  '${latestRead.translationId}',
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _continueReading(context, ref, latestRead),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: const Icon(Icons.search_rounded),
              title: Text(l10n.searchBible),
              subtitle: Text(l10n.searchBibleHint),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const BibleSearchScreen(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: const Icon(Icons.bookmarks_outlined),
              title: Text(l10n.bookmarksNotes),
              subtitle: Text(l10n.studyToolsNotice),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const BibleSavedVersesScreen(),
                ),
              ),
            ),
          ),
          if (userDataState.asData?.value.syncPending == true) ...[
            const SizedBox(height: 12),
            MaterialBanner(
              content: Text(l10n.bibleSyncPending),
              actions: [
                TextButton(
                  onPressed: () async {
                    try {
                      await ref
                          .read(bibleUserDataProvider.notifier)
                          .retrySync();
                    } on Exception catch (error) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(error.toString())));
                    }
                  },
                  child: Text(l10n.retrySync),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _continueReading(
    BuildContext context,
    WidgetRef ref,
    BibleReadingLocation location,
  ) async {
    try {
      final repository = ref.read(bibleRepositoryProvider);
      final books = await repository.getBooks(
        translationId: location.translationId,
      );
      final book = books.firstWhere((item) => item.usfm == location.bookUsfm);
      final translation = BibleTranslation.localTranslations.firstWhere(
        (item) => item.id == location.translationId,
      );
      if (!context.mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => BibleReaderScreen(
            translation: translation,
            book: book,
            chapterNumber: location.chapter,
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
}
