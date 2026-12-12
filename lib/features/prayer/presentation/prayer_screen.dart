import 'package:material_ui/material_ui.dart';

import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/widgets/bethel_app_bar.dart';

class PrayerScreen extends StatelessWidget {
  const PrayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: BethelAppBar(title: l10n.prayer, subtitle: l10n.prayerSubtitle),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: const Icon(Icons.lock_outline),
              title: Text(l10n.privateByDefault),
              subtitle: Text(l10n.prayerPrivacyNotice),
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            leading: const Icon(Icons.edit_note_outlined),
            title: Text(l10n.prayerJournal),
            subtitle: Text(l10n.guestEntriesLocal),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.notifications_none),
            title: Text(l10n.prayerReminders),
            subtitle: Text(l10n.remindersSetupNotice),
          ),
        ],
      ),
    );
  }
}
