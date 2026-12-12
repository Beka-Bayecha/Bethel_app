import 'package:material_ui/material_ui.dart';

import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/widgets/bethel_app_bar.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: BethelAppBar(
        title: l10n.community,
        subtitle: l10n.communitySubtitle,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.groups_outlined, size: 44),
              const SizedBox(height: 16),
              Text(l10n.communitySetupNotice, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
