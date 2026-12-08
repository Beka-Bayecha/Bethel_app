import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/bethel_app_bar.dart';

class WorshipScreen extends StatelessWidget {
  const WorshipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: BethelAppBar(title: 'Worship', subtitle: 'Prepare your heart'),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.library_music_outlined, size: 44),
              SizedBox(height: 16),
              Text(
                'Worship will connect authorized music and media.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
