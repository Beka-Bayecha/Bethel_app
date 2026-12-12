import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../data/models/bible_book.dart';
import '../../data/models/bible_translation.dart';
import '../bible_error_message.dart';
import '../providers/bible_providers.dart';
import 'bible_reader_screen.dart';

class BibleBooksScreen extends ConsumerStatefulWidget {
  const BibleBooksScreen({super.key, required this.translation});

  final BibleTranslation translation;

  @override
  ConsumerState<BibleBooksScreen> createState() => _BibleBooksScreenState();
}

class _BibleBooksScreenState extends ConsumerState<BibleBooksScreen> {
  late Future<List<BibleBook>> _booksFuture;
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _testament = 'all';

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadBooks() {
    _booksFuture = ref
        .read(bibleRepositoryProvider)
        .getBooks(translationId: widget.translation.id);
  }

  void _retryLoading() {
    setState(_loadBooks);
  }

  Future<void> _chooseChapter(BibleBook book) async {
    final chapter = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => _ChapterPicker(book: book),
    );
    if (chapter == null || !mounted) return;

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BibleReaderScreen(
          translation: widget.translation,
          book: book,
          chapterNumber: chapter,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.translation.name),
            Text(
              widget.translation.languageName,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value.trim()),
              decoration: InputDecoration(
                hintText: l10n.bookSearchHint,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: l10n.clearSearch,
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.close_rounded),
                      ),
                filled: true,
                fillColor: scheme.surfaceContainerHighest.withValues(
                  alpha: 0.4,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'all', label: Text(l10n.allBooks)),
                ButtonSegment(value: 'old', label: Text(l10n.oldTestament)),
                ButtonSegment(value: 'new', label: Text(l10n.newTestament)),
              ],
              selected: {_testament},
              onSelectionChanged: (selection) =>
                  setState(() => _testament = selection.first),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<BibleBook>>(
              future: _booksFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return _BooksMessage(
                    message: bibleErrorMessage(
                      l10n,
                      snapshot.error!,
                      fallback: l10n.unableLoadBooks,
                    ),
                    action: OutlinedButton(
                      onPressed: _retryLoading,
                      child: Text(l10n.tryAgain),
                    ),
                  );
                }

                final books = (snapshot.data ?? const <BibleBook>[]).where((
                  book,
                ) {
                  final matchesTestament =
                      _testament == 'all' || book.testament == _testament;
                  final matchesQuery =
                      _query.isEmpty ||
                      '${book.name} ${book.usfm} ${book.bookNumber}'
                          .toLowerCase()
                          .contains(_query.toLowerCase());
                  return matchesTestament && matchesQuery;
                }).toList();

                if (books.isEmpty) {
                  return _BooksMessage(message: l10n.noBooksFound);
                }
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  itemCount: books.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final book = books[index];
                    return Card(
                      clipBehavior: Clip.antiAlias,
                      child: ListTile(
                        onTap: () => _chooseChapter(book),
                        leading: CircleAvatar(
                          backgroundColor: scheme.primaryContainer,
                          child: Text('${book.bookNumber}'),
                        ),
                        title: Text(
                          book.commonName,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        subtitle: Text(
                          '${book.testament == 'old' ? l10n.oldTestament : l10n.newTestament}'
                          ' · ${book.numberOfChapters} ${l10n.chapters}',
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ChapterPicker extends StatelessWidget {
  const _ChapterPicker({required this.book});

  final BibleBook book;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${l10n.selectChapter} · ${book.commonName}',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 18),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.55,
              ),
              child: GridView.builder(
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 1.15,
                ),
                itemCount: book.numberOfChapters,
                itemBuilder: (context, index) {
                  final chapter = index + 1;
                  return FilledButton.tonal(
                    onPressed: () => Navigator.pop(context, chapter),
                    child: Text('$chapter'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BooksMessage extends StatelessWidget {
  const _BooksMessage({required this.message, this.action});

  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            if (action != null) ...[const SizedBox(height: 12), action!],
          ],
        ),
      ),
    );
  }
}
