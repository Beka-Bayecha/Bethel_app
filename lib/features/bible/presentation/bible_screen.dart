import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/bethel_app_bar.dart';

class BibleScreen extends StatelessWidget {
  const BibleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BethelAppBar(title: 'Bible', subtitle: 'Read and study'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          _BibleStatusCard(),
          SizedBox(height: 12),
          ListTile(
            leading: Icon(Icons.search),
            title: Text('Search Scripture'),
            subtitle: Text('Available after a licensed translation is configured'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.bookmarks_outlined),
            title: Text('Bookmarks & notes'),
            subtitle: Text('Personal tools will remain separate from Scripture'),
          ),
        ],
      ),
    );
  }
}

class _BibleStatusCard extends StatelessWidget {
  const _BibleStatusCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.menu_book_outlined,
              color: Theme.of(context).colorScheme.primary,
              size: 32,
            ),
            const SizedBox(height: 16),
            Text(
              'Translation not configured',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Connect a legally licensed English, Amharic, or Afaan Oromo Bible data source before enabling reading.',
            ),
          ],
        ),
      ),
    );
  }
}
