import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/bethel_app_bar.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: BethelAppBar(title: 'Community', subtitle: 'Connect with care'),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.groups_outlined, size: 44),
              SizedBox(height: 16),
              Text(
                'Community features require authentication and moderation policies.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
