import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../data/models/bible_book.dart';
import '../../data/models/bible_chapter.dart';
import '../../data/models/bible_translation.dart';
import '../../data/models/bible_user_data.dart';
import '../../data/repositories/bible_user_data_repository.dart';
import '../bible_error_message.dart';
import '../providers/bible_providers.dart';

class BibleReaderScreen extends ConsumerStatefulWidget {
  const BibleReaderScreen({
    super.key,
    required this.translation,
    required this.book,
    required this.chapterNumber,
  });

  final BibleTranslation translation;
  final BibleBook book;
  final int chapterNumber;

  @override
  ConsumerState<BibleReaderScreen> createState() => _BibleReaderScreenState();
}

class _BibleReaderScreenState extends ConsumerState<BibleReaderScreen> {
  late BibleTranslation _translation;
  late BibleBook _book;
  late int _chapterNumber;
  late Future<BibleChapter> _chapterFuture;

  @override
  void initState() {
    super.initState();
    _translation = widget.translation;
    _book = widget.book;
    _chapterNumber = widget.chapterNumber;
    _loadChapter();
  }

  void _loadChapter() {
    _chapterFuture = ref
        .read(bibleRepositoryProvider)
        .getChapter(
          translationId: _translation.id,
          bookId: _book.usfm!,
          chapterNumber: _chapterNumber,
        );
    _recordReading();
  }

  Future<void> _recordReading() async {
    try {
      await ref.read(bibleUserDataProvider.future);
      await ref
          .read(bibleUserDataProvider.notifier)
          .recordReading(
            translationId: _translation.id,
            bookUsfm: _book.usfm!,
            chapter: _chapterNumber,
          );
    } on Exception catch (error) {
      if (!mounted) return;
      _showMessage(error.toString());
    }
  }

  Future<void> _goToChapter(int chapter) async {
    if (chapter < 1 || chapter > _book.numberOfChapters) return;
    setState(() {
      _chapterNumber = chapter;
      _loadChapter();
    });
  }

  Future<void> _moveChapter(int direction) async {
    final books = await ref
        .read(bibleRepositoryProvider)
        .getBooks(translationId: _translation.id);
    final bookIndex = books.indexWhere((item) => item.usfm == _book.usfm);
    if (bookIndex < 0) return;

    if (direction < 0 && _chapterNumber > 1) {
      await _goToChapter(_chapterNumber - 1);
      return;
    }
    if (direction > 0 && _chapterNumber < _book.numberOfChapters) {
      await _goToChapter(_chapterNumber + 1);
      return;
    }

    final nextBookIndex = bookIndex + direction;
    if (nextBookIndex < 0 || nextBookIndex >= books.length) return;
    setState(() {
      _book = books[nextBookIndex];
      _chapterNumber = direction < 0 ? _book.numberOfChapters : 1;
      _loadChapter();
    });
  }

  Future<void> _switchTranslation(String translationId) async {
    final translation = BibleTranslation.localTranslations.firstWhere(
      (item) => item.id == translationId,
    );
    var syncPending = false;
    try {
      await ref.read(bibleUserDataProvider.future);
      try {
        await ref
            .read(bibleUserDataProvider.notifier)
            .setTranslation(translation.id);
      } on BibleUserDataException catch (error) {
        if (!error.locallySaved) rethrow;
        syncPending = true;
      }
      final books = await ref
          .read(bibleRepositoryProvider)
          .getBooks(translationId: translation.id);
      final translatedBook = books.firstWhere(
        (item) => item.usfm == _book.usfm,
      );
      if (!mounted) return;
      setState(() {
        _translation = translation;
        _book = translatedBook;
        _chapterNumber = _chapterNumber.clamp(
          1,
          translatedBook.numberOfChapters,
        );
        _loadChapter();
      });
      if (syncPending && mounted) {
        _showMessage(AppLocalizations.of(context).bibleSyncPending);
      }
    } on Exception catch (error) {
      if (mounted) _showMessage(error.toString());
    }
  }

  Future<void> _openReadingSettings(BibleUserData data) async {
    var fontSize = data.fontSize;
    var lineSpacing = data.lineSpacing;
    final settings = await showDialog<(double, double)>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(AppLocalizations.of(context).readingSettings),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _SettingSlider(
                title: AppLocalizations.of(context).fontSize,
                value: fontSize,
                min: 16,
                max: 32,
                divisions: 16,
                displayValue: fontSize.toStringAsFixed(0),
                onChanged: (value) => setDialogState(() => fontSize = value),
              ),
              _SettingSlider(
                title: AppLocalizations.of(context).lineSpacing,
                value: lineSpacing,
                min: 1.2,
                max: 2.2,
                divisions: 10,
                displayValue: lineSpacing.toStringAsFixed(1),
                onChanged: (value) => setDialogState(() => lineSpacing = value),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(AppLocalizations.of(context).cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, (fontSize, lineSpacing)),
              child: Text(AppLocalizations.of(context).save),
            ),
          ],
        ),
      ),
    );
    if (settings == null || !mounted) return;
    try {
      await ref
          .read(bibleUserDataProvider.notifier)
          .setReadingPreferences(
            fontSize: settings.$1,
            lineSpacing: settings.$2,
          );
    } on Exception catch (error) {
      if (mounted) _showMessage(error.toString());
    }
  }

  Future<void> _showVerseActions(BibleVerse verse, BibleUserData data) async {
    final l10n = AppLocalizations.of(context);
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        final annotation =
            data.annotations[bibleVerseKey(
              _translation.id,
              _book.usfm!,
              _chapterNumber,
              verse.number,
            )];
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text(
                    '${l10n.verseActions} · '
                    '${_book.commonName} $_chapterNumber:${verse.number}',
                  ),
                  titleTextStyle: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                _ActionTile(
                  icon: annotation?.isBookmarked == true
                      ? Icons.bookmark_remove_outlined
                      : Icons.bookmark_add_outlined,
                  title: annotation?.isBookmarked == true
                      ? l10n.removeVerseBookmark
                      : l10n.bookmarkVerse,
                  action: 'bookmark',
                ),
                _ActionTile(
                  icon: Icons.palette_outlined,
                  title: annotation?.highlightColor == null
                      ? l10n.highlightVerse
                      : l10n.removeVerseHighlight,
                  action: annotation?.highlightColor == null
                      ? 'highlight'
                      : 'clear-highlight',
                ),
                _ActionTile(
                  icon: Icons.edit_note_rounded,
                  title: l10n.personalVerseNote,
                  action: 'note',
                ),
                _ActionTile(
                  icon: Icons.copy_rounded,
                  title: l10n.copyVerse,
                  action: 'copy',
                ),
                _ActionTile(
                  icon: Icons.share_outlined,
                  title: l10n.shareVerse,
                  action: 'share',
                ),
              ],
            ),
          ),
        );
      },
    );
    if (action == null || !mounted) return;

    switch (action) {
      case 'bookmark':
        final key = bibleVerseKey(
          _translation.id,
          _book.usfm!,
          _chapterNumber,
          verse.number,
        );
        final current = data.annotations[key]?.isBookmarked ?? false;
        await _updateVerse(verse, data, isBookmarked: !current);
        break;
      case 'highlight':
        final color = await _chooseHighlight();
        if (color != null) {
          await _updateVerse(verse, data, highlightColor: color);
        }
        break;
      case 'clear-highlight':
        await _updateVerse(verse, data, clearHighlight: true);
        break;
      case 'note':
        await _editNote(verse, data);
        break;
      case 'copy':
        await Clipboard.setData(ClipboardData(text: _shareText(verse)));
        if (mounted) _showMessage(l10n.verseCopied);
        break;
      case 'share':
        try {
          await SharePlus.instance.share(ShareParams(text: _shareText(verse)));
        } on Exception catch (error) {
          if (mounted) _showMessage(error.toString());
        }
        break;
    }
  }

  Future<String?> _chooseHighlight() {
    const colors = <String, Color>{
      '#FFF0A6': Color(0xFFFFF0A6),
      '#D7B978': Color(0xFFD7B978),
      '#B9D8C2': Color(0xFFB9D8C2),
    };
    return showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 18,
            children: [
              for (final entry in colors.entries)
                IconButton(
                  tooltip: entry.key,
                  onPressed: () => Navigator.pop(context, entry.key),
                  icon: CircleAvatar(
                    backgroundColor: entry.value,
                    child: const Icon(Icons.check, color: Colors.black87),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _editNote(BibleVerse verse, BibleUserData data) async {
    final key = bibleVerseKey(
      _translation.id,
      _book.usfm!,
      _chapterNumber,
      verse.number,
    );
    final controller = TextEditingController(
      text: data.annotations[key]?.note ?? '',
    );
    final note = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context).personalVerseNote),
        content: TextField(
          controller: controller,
          autofocus: true,
          minLines: 3,
          maxLines: 7,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            hintText: AppLocalizations.of(context).personalVerseNote,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: Text(AppLocalizations.of(context).saveNote),
          ),
        ],
      ),
    );
    controller.dispose();
    if (note == null || !mounted) return;
    final saved = await _updateVerse(verse, data, note: note);
    if (saved && mounted) {
      _showMessage(AppLocalizations.of(context).noteSaved);
    }
  }

  Future<bool> _updateVerse(
    BibleVerse verse,
    BibleUserData data, {
    bool? isBookmarked,
    String? highlightColor,
    bool clearHighlight = false,
    String? note,
  }) async {
    try {
      await ref
          .read(bibleUserDataProvider.notifier)
          .updateVerse(
            translationId: _translation.id,
            bookUsfm: _book.usfm!,
            chapter: _chapterNumber,
            verse: verse.number,
            isBookmarked: isBookmarked,
            highlightColor: highlightColor,
            clearHighlight: clearHighlight,
            note: note,
          );
      return true;
    } on Exception catch (error) {
      if (mounted) _showMessage(error.toString());
      return false;
    }
  }

  String _shareText(BibleVerse verse) {
    return '${verse.text}\n\n${_book.commonName} '
        '$_chapterNumber:${verse.number} — ${_translation.name}';
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _retrySync() async {
    try {
      await ref.read(bibleUserDataProvider.notifier).retrySync();
    } on Exception catch (error) {
      if (mounted) _showMessage(error.toString());
    }
  }

  Color? _highlightColor(String? value) {
    if (value == null) return null;
    final hex = value.replaceFirst('#', '');
    final colorValue = int.tryParse('FF$hex', radix: 16);
    return colorValue == null ? null : Color(colorValue);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final userDataState = ref.watch(bibleUserDataProvider);
    final data = userDataState.asData?.value;
    final hasPrevious = _chapterNumber > 1 || _book.bookNumber > 1;
    final hasNext =
        _chapterNumber < _book.numberOfChapters || _book.bookNumber < 66;

    return Scaffold(
      appBar: AppBar(
        title: Text('${_book.commonName} $_chapterNumber'),
        actions: [
          PopupMenuButton<String>(
            tooltip: l10n.chooseBible,
            icon: const Icon(Icons.translate_rounded),
            onSelected: _switchTranslation,
            itemBuilder: (context) => [
              for (final translation in BibleTranslation.localTranslations)
                PopupMenuItem(
                  value: translation.id,
                  child: Text(translation.name),
                ),
            ],
          ),
          IconButton(
            tooltip: l10n.readingSettings,
            onPressed: data == null ? null : () => _openReadingSettings(data),
            icon: const Icon(Icons.text_fields_rounded),
          ),
          PopupMenuButton<int>(
            tooltip: l10n.selectChapter,
            icon: const Icon(Icons.grid_view_rounded),
            onSelected: _goToChapter,
            itemBuilder: (context) => [
              for (
                var chapter = 1;
                chapter <= _book.numberOfChapters;
                chapter++
              )
                PopupMenuItem(
                  value: chapter,
                  child: Text('${l10n.chapter} $chapter'),
                ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          if (data?.syncPending == true)
            MaterialBanner(
              content: Text(l10n.bibleSyncPending),
              actions: [
                TextButton(onPressed: _retrySync, child: Text(l10n.retrySync)),
              ],
            ),
          Expanded(
            child: userDataState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => _ReaderMessage(
                message: bibleErrorMessage(
                  l10n,
                  error,
                  fallback: l10n.bibleLoadError,
                ),
              ),
              data: (userData) => FutureBuilder<BibleChapter>(
                future: _chapterFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return _ReaderMessage(
                      message: bibleErrorMessage(
                        l10n,
                        snapshot.error!,
                        fallback: l10n.bibleLoadError,
                      ),
                    );
                  }
                  final chapter = snapshot.data!;
                  final verses = chapter.verses
                      .where((verse) => verse.hasText)
                      .toList();
                  final missingTextCount =
                      chapter.verses.length - verses.length;
                  if (verses.isEmpty) {
                    return _ReaderMessage(message: l10n.bibleLoadError);
                  }
                  return Column(
                    children: [
                      if (missingTextCount > 0)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                          child: Text(
                            l10n.bibleMissingVerseText,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                          ),
                        ),
                      Expanded(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 760),
                            child: ListView.builder(
                              key: ValueKey(
                                '${_translation.id}:${_book.usfm}:$_chapterNumber',
                              ),
                              padding: const EdgeInsets.fromLTRB(
                                24,
                                20,
                                24,
                                32,
                              ),
                              itemCount: verses.length,
                              itemBuilder: (context, index) {
                                final verse = verses[index];
                                final annotation =
                                    userData.annotations[bibleVerseKey(
                                      _translation.id,
                                      _book.usfm!,
                                      _chapterNumber,
                                      verse.number,
                                    )];
                                return _VerseTile(
                                  verse: verse,
                                  fontSize: userData.fontSize,
                                  lineSpacing: userData.lineSpacing,
                                  highlightColor: _highlightColor(
                                    annotation?.highlightColor,
                                  ),
                                  hasNote: annotation?.note.isNotEmpty == true,
                                  onTap: () =>
                                      _showVerseActions(verse, userData),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      SafeArea(
                        top: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
                          child: Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: hasPrevious
                                      ? () => _moveChapter(-1)
                                      : null,
                                  icon: const Icon(Icons.chevron_left_rounded),
                                  label: Text(l10n.previousChapter),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: FilledButton.icon(
                                  onPressed: hasNext
                                      ? () => _moveChapter(1)
                                      : null,
                                  icon: const Icon(Icons.chevron_right_rounded),
                                  label: Text(l10n.nextChapter),
                                  iconAlignment: IconAlignment.end,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VerseTile extends StatelessWidget {
  const _VerseTile({
    required this.verse,
    required this.fontSize,
    required this.lineSpacing,
    required this.highlightColor,
    required this.hasNote,
    required this.onTap,
  });

  final BibleVerse verse;
  final double fontSize;
  final double lineSpacing;
  final Color? highlightColor;
  final bool hasNote;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      label: '${verse.number}. ${verse.text}',
      child: Card(
        color: highlightColor?.withValues(alpha: 0.32),
        margin: const EdgeInsets.only(bottom: 6),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${verse.number}',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    verse.text,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontSize: fontSize,
                      height: lineSpacing,
                    ),
                  ),
                ),
                if (hasNote)
                  Padding(
                    padding: const EdgeInsets.only(left: 8, top: 3),
                    child: Icon(
                      Icons.sticky_note_2_outlined,
                      size: 17,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.action,
  });

  final IconData icon;
  final String title;
  final String action;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () => Navigator.pop(context, action),
    );
  }
}

class _SettingSlider extends StatelessWidget {
  const _SettingSlider({
    required this.title,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.displayValue,
    required this.onChanged,
  });

  final String title;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String displayValue;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$title · $displayValue'),
        Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          divisions: divisions,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class _ReaderMessage extends StatelessWidget {
  const _ReaderMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Text(message, textAlign: TextAlign.center),
      ),
    );
  }
}
