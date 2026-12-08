import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/bethel_app_bar.dart';
import 'screens/bible_translations_screen.dart';

class BibleScreen extends StatelessWidget {
  const BibleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BethelAppBar(title: 'Bible', subtitle: 'Read and study'),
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
                    'Explore the Word of God',
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Choose your preferred Bible translation '
                    'and begin your journey through Scripture.',
                  ),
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
                      label: const Text('Browse Bible Translations'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const ListTile(
            leading: Icon(Icons.search),
            title: Text('Search Scripture'),
            subtitle: Text(
              'Search will be available after reading is configured.',
            ),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.bookmarks_outlined),
            title: Text('Bookmarks & Notes'),
            subtitle: Text('Keep your personal study tools organized.'),
          ),
        ],
      ),
    );
  }
}
