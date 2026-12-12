import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../data/models/bible_book.dart';
import '../../data/models/bible_search_result.dart';
import '../../data/models/bible_translation.dart';
import '../../data/repositories/bible_user_data_repository.dart';
import '../bible_error_message.dart';
import '../providers/bible_providers.dart';
import 'bible_reader_screen.dart';

class BibleSearchScreen extends ConsumerStatefulWidget {
  const BibleSearchScreen({super.key});

  @override
  ConsumerState<BibleSearchScreen> createState() => _BibleSearchScreenState();
}

class _BibleSearchScreenState extends ConsumerState<BibleSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  String _query = '';
  String _translationId = 'am2000';
  List<BibleSearchResult> _results = const [];
  Object? _error;
  bool _isSearching = false;
  int _searchGeneration = 0;

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    _searchGeneration++;
    final query = value.trim();
    setState(() {
      _query = query;
      _results = const [];
      _error = null;
      _isSearching = query.isNotEmpty;
    });
    if (query.isEmpty) return;
    _debounce = Timer(
      const Duration(milliseconds: 350),
      () => _performSearch(query),
    );
  }

  Future<void> _performSearch(String query) async {
    final generation = ++_searchGeneration;
    try {
      final results = await ref
          .read(bibleRepositoryProvider)
          .search(translationId: _translationId, query: query, limit: 150);
      if (!mounted || generation != _searchGeneration) return;
      setState(() {
        _results = results;
        _isSearching = false;
      });
    } on Exception catch (error) {
      if (!mounted || generation != _searchGeneration) return;
      setState(() {
        _error = error;
        _isSearching = false;
      });
    }
  }

  Future<void> _changeTranslation(String translationId) async {
    if (_translationId == translationId) return;
    _searchGeneration++;
    var syncPending = false;
    try {
      await ref.read(bibleUserDataProvider.future);
      try {
        await ref
            .read(bibleUserDataProvider.notifier)
            .setTranslation(translationId);
      } on BibleUserDataException catch (error) {
        if (!error.locallySaved) rethrow;
        syncPending = true;
      }
      if (!mounted) return;
      setState(() {
        _translationId = translationId;
        _results = const [];
        _error = null;
      });
      if (syncPending) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).bibleSyncPending),
          ),
        );
      }
      if (_query.isNotEmpty) _performSearch(_query);
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  Future<void> _openResult(BibleSearchResult result) async {
    try {
      final books = await ref
          .read(bibleRepositoryProvider)
          .getBooks(translationId: _translationId);
      final book = books.firstWhere(
        (BibleBook item) => item.usfm == result.book.usfm,
      );
      final translation = BibleTranslation.localTranslations.firstWhere(
        (item) => item.id == _translationId,
      );
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => BibleReaderScreen(
            translation: translation,
            book: book,
            chapterNumber: result.chapter,
          ),
        ),
      );
    } on Exception catch (error) {
      if (!mounted) return;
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final userDataState = ref.watch(bibleUserDataProvider);
    final selectedId = userDataState.asData?.value.selectedTranslationId;
    if (selectedId != null && selectedId != _translationId) {
      _translationId = selectedId;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.searchBible),
        actions: [
          PopupMenuButton<String>(
            tooltip: l10n.chooseBible,
            icon: const Icon(Icons.translate_rounded),
            onSelected: _changeTranslation,
            itemBuilder: (context) => [
              for (final translation in BibleTranslation.localTranslations)
                PopupMenuItem(
                  value: translation.id,
                  child: Text(translation.name),
                ),
            ],
          ),
        ],
      ),
      body: userDataState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              bibleErrorMessage(l10n, error, fallback: l10n.bibleLoadError),
            ),
          ),
        ),
        data: (_) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: TextField(
                controller: _searchController,
                autofocus: true,
                textInputAction: TextInputAction.search,
                onChanged: _onQueryChanged,
                onSubmitted: (query) {
                  _debounce?.cancel();
                  _performSearch(query.trim());
                },
                decoration: InputDecoration(
                  hintText: l10n.searchBibleHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: l10n.clearSearch,
                          onPressed: () {
                            _searchController.clear();
                            _onQueryChanged('');
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(child: _buildResults(l10n)),
          ],
        ),
      ),
    );
  }

  Widget _buildResults(AppLocalizations l10n) {
    if (_isSearching) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 12),
            Text(l10n.searchingBible),
          ],
        ),
      );
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            bibleErrorMessage(l10n, _error!, fallback: l10n.searchBibleError),
          ),
        ),
      );
    }
    if (_query.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Text(l10n.searchBibleHint, textAlign: TextAlign.center),
        ),
      );
    }
    if (_results.isEmpty) {
      return Center(child: Text(l10n.searchBibleNoResults));
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      itemCount: _results.length,
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final result = _results[index];
        return Card(
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            onTap: () => _openResult(result),
            contentPadding: const EdgeInsets.all(14),
            title: Text(
              '${result.book.name} ${result.chapter}:${result.verse}',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                result.text,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            trailing: const Icon(Icons.arrow_forward_rounded),
          ),
        );
      },
    );
  }
}
