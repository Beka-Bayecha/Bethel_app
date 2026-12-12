import 'package:material_ui/material_ui.dart';

import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/widgets/bethel_app_bar.dart';
import 'screens/bible_translations_screen.dart';

class BibleScreen extends StatelessWidget {
  const BibleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: BethelAppBar(title: l10n.bible, subtitle: l10n.bibleSubtitle),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.menu_book_rounded,
                    size: 36,
                    color: Theme.of(context).colorScheme.primary,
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
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const BibleTranslationsScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.menu_book),
                      label: Text(l10n.browseTranslations),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.search),
            title: Text(l10n.searchScripture),
            subtitle: Text(l10n.searchSetupNotice),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.bookmarks_outlined),
            title: Text(l10n.bookmarksNotes),
            subtitle: Text(l10n.studyToolsNotice),
          ),
        ],
      ),
    );
  }
}
