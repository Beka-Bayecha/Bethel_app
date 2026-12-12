import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/locale_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../generated/l10n/app_localizations.dart';

class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(appLocaleProvider);
    final l10n = AppLocalizations.of(context);
    final selectedLanguage = locale?.languageCode ?? 'system';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.back,
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(l10n.more),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          _MenuTile(
            icon: Icons.insights_outlined,
            title: l10n.spiritualGrowth,
            subtitle: l10n.growthSubtitle,
            onTap: () => context.push('/growth'),
          ),
          _MenuTile(
            icon: Icons.wb_sunny_outlined,
            title: l10n.dailyDevotion,
            subtitle: l10n.dailyDevotionDescription,
            onTap: () => context.push('/devotion'),
          ),
          _MenuTile(
            icon: Icons.school_outlined,
            title: l10n.bibleStudy,
            subtitle: l10n.bibleStudyDescription,
            onTap: () => context.push('/learning/bible_study'),
          ),
          _MenuTile(
            icon: Icons.volunteer_activism_outlined,
            title: l10n.christianLiving,
            subtitle: l10n.christianLivingDescription,
            onTap: () => context.push('/learning/christian_living'),
          ),
          _MenuTile(
            icon: Icons.calendar_month_outlined,
            title: l10n.readingPlans,
            subtitle: l10n.readingPlansDescription,
            onTap: () => context.push('/reading-plans'),
          ),
          _MenuTile(
            icon: Icons.church_outlined,
            title: l10n.churchEvents,
            subtitle: l10n.churchEventsDescription,
            onTap: () => context.push('/churches'),
          ),
          _MenuTile(
            icon: Icons.auto_awesome_outlined,
            title: l10n.bethelAi,
            subtitle: l10n.aiDescription,
            onTap: () => context.push('/ai'),
          ),
          _MenuTile(
            icon: Icons.bookmarks_outlined,
            title: l10n.bookmarksNotes,
            subtitle: l10n.personalStudyTools,
            onTap: () => context.push('/bookmarks'),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.language,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DropdownButton<String>(
                value: selectedLanguage,
                isExpanded: true,
                underline: const SizedBox.shrink(),
                items: [
                  DropdownMenuItem(
                    value: 'system',
                    child: Text(l10n.systemDefault),
                  ),
                  DropdownMenuItem(value: 'en', child: Text(l10n.english)),
                  DropdownMenuItem(value: 'am', child: Text(l10n.amharic)),
                  DropdownMenuItem(value: 'om', child: Text(l10n.afaanOromo)),
                ],
                onChanged: (value) {
                  final nextLocale = switch (value) {
                    'en' => const Locale('en'),
                    'am' => const Locale('am'),
                    'om' => const Locale('om'),
                    _ => null,
                  };
                  ref.read(appLocaleProvider.notifier).setLocale(nextLocale);
                },
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            l10n.appearance,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment(
                value: ThemeMode.system,
                label: Text(l10n.systemTheme),
                icon: Icon(Icons.brightness_auto_outlined),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                label: Text(l10n.lightTheme),
                icon: Icon(Icons.light_mode_outlined),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                label: Text(l10n.darkTheme),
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
          Card(
            child: ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text(l10n.guestMode),
              subtitle: Text(l10n.guestDescription),
              trailing: const Icon(Icons.info_outline_rounded),
              onTap: () => showDialog<void>(
                context: context,
                builder: (context) => AlertDialog(
                  icon: const Icon(Icons.person_outline_rounded),
                  title: Text(l10n.guestMode),
                  content: Text(l10n.guestDescription),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(l10n.cancel),
                    ),
                  ],
                ),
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
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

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
        onTap: onTap,
        trailing: onTap == null ? null : const Icon(Icons.chevron_right),
      ),
    );
  }
}
