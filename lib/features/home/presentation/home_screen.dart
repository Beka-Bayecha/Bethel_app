import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../generated/l10n/app_localizations.dart';
import '../../../shared/widgets/bethel_app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: BethelAppBar(title: l10n.goodMorning, subtitle: l10n.tagline),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          _VerseOfDayCard(
            theme: theme,
            title: l10n.verseOfDay,
            notice: l10n.scriptureContentNotice,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _QuickCard(
                  icon: Icons.auto_stories_outlined,
                  title: l10n.continueReading,
                  subtitle: l10n.reading,
                  color: theme.colorScheme.primary,
                  onTap: () => context.go('/bible'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickCard(
                  icon: Icons.favorite_outline,
                  title: l10n.prayer,
                  subtitle: l10n.yourPrayerRoom,
                  color: theme.colorScheme.secondary,
                  onTap: () => context.go('/prayer'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            l10n.today,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          _TodayTile(
            icon: Icons.self_improvement_outlined,
            title: l10n.dailyDevotion,
            subtitle: l10n.devotionSubtitle,
          ),
          const SizedBox(height: 10),
          _TodayTile(
            icon: Icons.insights_outlined,
            title: l10n.spiritualRhythm,
            subtitle: l10n.rhythmSubtitle,
            onTap: () => context.push('/growth'),
          ),
        ],
      ),
    );
  }
}

class _VerseOfDayCard extends StatelessWidget {
  const _VerseOfDayCard({
    required this.theme,
    required this.title,
    required this.notice,
  });

  final ThemeData theme;
  final String title;
  final String notice;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withValues(alpha: 0.72),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.wb_sunny_outlined, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                title,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            notice,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              height: 1.25,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 18),
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

class _TodayTile extends StatelessWidget {
  const _TodayTile({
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
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(icon),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: onTap == null ? null : const Icon(Icons.chevron_right),
      ),
    );
  }
}
