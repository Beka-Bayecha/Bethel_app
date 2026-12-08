import 'package:material_ui/material_ui.dart';

import '../../data/models/bible_translation.dart';
import '../../data/repositories/bible_repository.dart';
import '../../../../core/services/bible_api_service.dart';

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

  void _retryLoading() {
    setState(() {
      _translationsFuture = _repository.getTranslations();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose a Bible'), centerTitle: true),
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
                  const Text('Unable to load translations'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _retryLoading,
                    child: const Text('Try again'),
                  ),
                ],
              ),
            );
          }

          final translations = snapshot.data ?? [];

          if (translations.isEmpty) {
            return const Center(child: Text('No translations available'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: translations.length,
            itemBuilder: (context, index) {
              final translation = translations[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const CircleAvatar(
                    child: Icon(Icons.menu_book_rounded),
                  ),
                  title: Text(translation.name),
                  subtitle: Text(translation.languageName),
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${translation.name} selected')),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
