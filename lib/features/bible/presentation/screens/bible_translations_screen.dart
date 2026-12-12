import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../data/models/bible_translation.dart';
import '../../data/repositories/bible_repository.dart';
import '../../../../core/services/bible_api_service.dart';
import 'bible_books_screen.dart';

class BibleTranslationsScreen extends StatefulWidget {
  const BibleTranslationsScreen({super.key});

  @override
  State<BibleTranslationsScreen> createState() =>
      _BibleTranslationsScreenState();
}

class _BibleTranslationsScreenState extends State<BibleTranslationsScreen> {
  late final BibleRepository _repository;
  late Future<List<BibleTranslation>> _translationsFuture;

  @override
  void initState() {
    super.initState();
    _repository = BibleRepository(BibleApiService());
    _translationsFuture = _repository.getTranslations();
  }

  bool _matches(BibleTranslation translation, List<String> terms) {
    final searchable =
        '${translation.name} ${translation.id} '
                '${translation.shortName ?? ''} '
                '${translation.languageName} '
                '${translation.languageCode}'
            .toLowerCase();

    return terms.any((term) => searchable.contains(term.toLowerCase()));
  }

  BibleTranslation? _findTranslation(
    List<BibleTranslation> translations,
    List<String> terms,
  ) {
    for (final translation in translations) {
      if (_matches(translation, terms)) {
        return translation;
      }
    }
    return null;
  }

  void _retryLoading() {
    setState(() {
      _translationsFuture = _repository.getTranslations();
    });
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 20, 4, 10),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(fontWeight: FontWeight.w800),
      ),
    );
  }

  Widget _translationTile(
    BibleTranslation translation, {
    String? displayName,
    String? subtitle,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.menu_book_rounded)),
        title: Text(displayName ?? translation.name),
        subtitle: Text(subtitle ?? translation.languageName),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => BibleBooksScreen(translation: translation),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.chooseBible), centerTitle: true),
      body: FutureBuilder<List<BibleTranslation>>(
        future: _translationsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off_rounded, size: 48),
                  const SizedBox(height: 16),
                  Text(l10n.unableLoadTranslations),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _retryLoading,
                    child: Text(l10n.tryAgain),
                  ),
                ],
              ),
            );
          }

          final allTranslations = snapshot.data ?? [];

          // Preferred editions.
          final kjv = _findTranslation(allTranslations, [
            'king james version',
            'king james',
            'kjv',
          ]);

          final amharic = _findTranslation(allTranslations, ['አዲሱ መደበኛ ትርጉም']);

          final oromo = _findTranslation(allTranslations, [
            'macaafa qulqulluu',
          ]);

          // Keep the preferred editions out of More Languages.
          final preferredIds = {
            if (kjv != null) kjv.id,
            if (amharic != null) amharic.id,
            if (oromo != null) oromo.id,
          };

          final others =
              allTranslations
                  .where(
                    (translation) => !preferredIds.contains(translation.id),
                  )
                  .toList()
                ..sort((a, b) {
                  final languageComparison = a.languageName
                      .toLowerCase()
                      .compareTo(b.languageName.toLowerCase());

                  if (languageComparison != 0) {
                    return languageComparison;
                  }

                  return a.name.toLowerCase().compareTo(b.name.toLowerCase());
                });

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _sectionTitle(l10n.yourBibles),

              _sectionTitle(l10n.english),
              if (kjv != null)
                _translationTile(
                  kjv,
                  displayName: 'King James Version (KJV)',
                  subtitle: l10n.english,
                )
              else
                Text(l10n.kjvNotFound),

              _sectionTitle(l10n.amharicSection),
              if (amharic != null)
                _translationTile(
                  amharic,
                  displayName: 'አዲሱ መደበኛ ትርጉም',
                  subtitle: l10n.amharic,
                )
              else
                Text(l10n.amharicNotFound),

              _sectionTitle(l10n.afaanOromo),
              if (oromo != null)
                _translationTile(
                  oromo,
                  displayName: 'Hiika Afaan Oromoo',
                  subtitle: l10n.afaanOromo,
                )
              else
                Text(l10n.oromoNotFound),

              if (others.isNotEmpty) ...[
                _sectionTitle(l10n.moreLanguages),
                for (final translation in others) _translationTile(translation),
              ],
            ],
          );
        },
      ),
    );
  }
}
