import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/theme_provider.dart';

class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('More'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const _MenuTile(
            icon: Icons.wb_sunny_outlined,
            title: 'Daily Devotion',
            subtitle: 'Reflection, Scripture, application, and prayer',
          ),
          const _MenuTile(
            icon: Icons.school_outlined,
            title: 'Bible Study',
            subtitle: 'Guides and structured study',
          ),
          const _MenuTile(
            icon: Icons.volunteer_activism_outlined,
            title: 'Christian Living',
            subtitle: 'Faith-centered habits and guidance',
          ),
          const _MenuTile(
            icon: Icons.calendar_month_outlined,
            title: 'Reading Plans',
            subtitle: 'Create and follow personal plans',
          ),
          const _MenuTile(
            icon: Icons.church_outlined,
            title: 'Church & Events',
            subtitle: 'Local events and community gatherings',
          ),
          const _MenuTile(
            icon: Icons.auto_awesome_outlined,
            title: 'BETHEL AI',
            subtitle: 'Requires an approved AI integration',
          ),
          const _MenuTile(
            icon: Icons.bookmarks_outlined,
            title: 'Bookmarks & Notes',
            subtitle: 'Personal study tools',
          ),
          const SizedBox(height: 18),
          Text(
            'Appearance',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(
                value: ThemeMode.system,
                label: Text('System'),
                icon: Icon(Icons.brightness_auto_outlined),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                label: Text('Light'),
                icon: Icon(Icons.light_mode_outlined),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                label: Text('Dark'),
                icon: Icon(Icons.dark_mode_outlined),
              ),
            ],
            selected: {themeMode},
            onSelectionChanged: (selection) {
              ref
                  .read(themeModeProvider.notifier)
                  .setThemeMode(selection.first);
            },
          ),
          const SizedBox(height: 18),
          const Card(
            child: ListTile(
              leading: Icon(Icons.person_outline),
              title: Text('Guest mode'),
              subtitle: Text(
                'Explore without an account. Local-only notes and settings are preserved on this device.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(icon),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
