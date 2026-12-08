import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/bethel_app_bar.dart';

class PrayerScreen extends StatelessWidget {
  const PrayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BethelAppBar(title: 'Prayer', subtitle: 'A quiet, private room'),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Card(
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: Icon(Icons.lock_outline),
              title: Text('Private by default'),
              subtitle: Text(
                'Prayer entries stay private unless you explicitly choose to share them.',
              ),
            ),
          ),
          SizedBox(height: 12),
          ListTile(
            leading: Icon(Icons.edit_note_outlined),
            title: Text('Prayer journal'),
            subtitle: Text('Guest entries use local storage'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.notifications_none),
            title: Text('Prayer reminders'),
            subtitle: Text('Local reminder configuration is next'),
          ),
        ],
      ),
    );
  }
}
