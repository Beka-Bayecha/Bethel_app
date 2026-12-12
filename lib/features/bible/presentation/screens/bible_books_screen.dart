import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../data/models/bible_book.dart';
import '../../data/models/bible_translation.dart';

import '../../../../core/services/bible_api_service.dart';

class BibleBooksScreen extends StatefulWidget {
  const BibleBooksScreen({super.key, required this.translation});

  final BibleTranslation translation;

  @override
  State<BibleBooksScreen> createState() => _BibleBooksScreenState();
}

class _BibleBooksScreenState extends State<BibleBooksScreen> {
  late final BibleApiService _apiService;
  late Future<List<BibleBook>> _booksFuture;

  @override
  void initState() {
    super.initState();
    _apiService = BibleApiService();
    _booksFuture = _loadBooks();
  }

  Future<List<BibleBook>> _loadBooks() async {
    final results = await _apiService.getBooks(
      translationId: widget.translation.id,
    );

    return results
        .whereType<Map<String, dynamic>>()
        .map(BibleBook.fromJson)
        .toList();
  }

  void _retryLoading() {
    setState(() {
      _booksFuture = _loadBooks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(widget.translation.name)),
      body: FutureBuilder<List<BibleBook>>(
        future: _booksFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(l10n.unableLoadBooks),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _retryLoading,
                    child: Text(l10n.tryAgain),
                  ),
                ],
              ),
            );
          }

          final books = snapshot.data ?? [];

          if (books.isEmpty) {
            return Center(child: Text(l10n.noBooksAvailable));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(book.commonName),
                  subtitle: Text('${book.numberOfChapters} chapters'),
                  trailing: const Icon(Icons.chevron_right),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
