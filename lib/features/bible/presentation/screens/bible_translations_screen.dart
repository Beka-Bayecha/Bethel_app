import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../data/models/bible_translation.dart';
import '../../data/repositories/bible_user_data_repository.dart';
import '../providers/bible_providers.dart';
import 'bible_books_screen.dart';

class BibleTranslationsScreen extends ConsumerStatefulWidget {
  const BibleTranslationsScreen({super.key});

  @override
  ConsumerState<BibleTranslationsScreen> createState() =>
      _BibleTranslationsScreenState();
}

class _BibleTranslationsScreenState
    extends ConsumerState<BibleTranslationsScreen> {
  late Future<List<BibleTranslation>> _translationsFuture;

  @override
  void initState() {
    super.initState();
    _translationsFuture = ref.read(bibleRepositoryProvider).getTranslations();
  }

  String _translationName(AppLocalizations l10n, BibleTranslation translation) {
    return switch (translation.id) {
      'am2000' => l10n.bibleTranslationAm2000,
      'am1954' => l10n.bibleTranslationAm1954,
      'oromiffa' => l10n.bibleTranslationOromiffa,
      _ => translation.name,
    };
  }

  Future<void> _openTranslation(BibleTranslation translation) async {
    try {
      await ref.read(bibleUserDataProvider.future);
      await ref
          .read(bibleUserDataProvider.notifier)
          .setTranslation(translation.id);
    } on BibleUserDataException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
      if (!error.locallySaved) return;
    } on Exception catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
      return;
    }
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BibleBooksScreen(translation: translation),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final userData = ref.watch(bibleUserDataProvider).asData?.value;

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
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline_rounded, size: 44),
                    const SizedBox(height: 12),
                    Text(
                      '${l10n.unableLoadTranslations}\n${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () => setState(
                        () => _translationsFuture = ref
                            .read(bibleRepositoryProvider)
                            .getTranslations(),
                      ),
                      child: Text(l10n.tryAgain),
                    ),
                  ],
                ),
              ),
            );
          }

          final translations = snapshot.data ?? const <BibleTranslation>[];
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              Text(
                l10n.yourBibles,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              for (final translation in translations)
                _TranslationCard(
                  translation: translation,
                  displayName: _translationName(l10n, translation),
                  isSelected: userData?.selectedTranslationId == translation.id,
                  onTap: () => _openTranslation(translation),
                ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.info_outline_rounded),
                  ),
                  title: Text(l10n.english),
                  subtitle: Text(l10n.bibleKjvUnavailable),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TranslationCard extends StatelessWidget {
  const _TranslationCard({
    required this.translation,
    required this.displayName,
    required this.isSelected,
    required this.onTap,
  });

  final BibleTranslation translation;
  final String displayName;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: scheme.primaryContainer,
          child: Icon(Icons.menu_book_rounded, color: scheme.primary),
        ),
        title: Text(
          displayName,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: Text(translation.languageName),
        trailing: Icon(
          isSelected ? Icons.check_circle_rounded : Icons.arrow_forward_rounded,
          color: isSelected ? scheme.primary : scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
