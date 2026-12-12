import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n/app_localizations.dart';
import '../../../../shared/widgets/bethel_app_bar.dart';
import '../../data/models/church_directory_item.dart';
import '../providers/church_directory_provider.dart';

class ChurchEventsScreen extends StatelessWidget {
  const ChurchEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: BethelAppBar(
          title: l10n.churchEvents,
          subtitle: l10n.churchEventsDescription,
          showBackButton: true,
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
              child: TabBar(
                tabs: [
                  Tab(
                    icon: const Icon(Icons.church_outlined),
                    text: l10n.churchesTab,
                  ),
                  Tab(
                    icon: const Icon(Icons.event_outlined),
                    text: l10n.eventsTab,
                  ),
                ],
              ),
            ),
            const Expanded(
              child: TabBarView(children: [_ChurchesTab(), _EventsTab()]),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChurchesTab extends ConsumerStatefulWidget {
  const _ChurchesTab();

  @override
  ConsumerState<_ChurchesTab> createState() => _ChurchesTabState();
}

class _ChurchesTabState extends ConsumerState<_ChurchesTab> {
  final TextEditingController _searchController = TextEditingController();
  String _cityQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final churches = ref.watch(churchesProvider(_cityQuery));

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: TextField(
            controller: _searchController,
            textInputAction: TextInputAction.search,
            onSubmitted: (value) => setState(() => _cityQuery = value.trim()),
            decoration: InputDecoration(
              hintText: l10n.searchChurchesByCity,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _cityQuery.isEmpty
                  ? null
                  : IconButton(
                      tooltip: l10n.clearSearch,
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _cityQuery = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Expanded(
          child: churches.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => _DirectoryMessage(
              icon: Icons.cloud_off_outlined,
              message: error.toString(),
              action: OutlinedButton(
                onPressed: () => ref.invalidate(churchesProvider(_cityQuery)),
                child: Text(l10n.tryAgain),
              ),
            ),
            data: (items) => items.isEmpty
                ? _DirectoryMessage(
                    icon: Icons.church_outlined,
                    message: l10n.noChurchesFound,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    itemCount: items.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemBuilder: (context, index) => _ChurchCard(
                      church: items[index],
                      onTap: () => _showChurchDetails(context, items[index]),
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  void _showChurchDetails(BuildContext context, ChurchDirectoryItem church) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                church.name,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                [
                  church.address,
                  church.city,
                  church.region,
                ].where((part) => part.isNotEmpty).join(', '),
              ),
              if (church.description.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(church.description),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _EventsTab extends ConsumerStatefulWidget {
  const _EventsTab();

  @override
  ConsumerState<_EventsTab> createState() => _EventsTabState();
}

class _EventsTabState extends ConsumerState<_EventsTab> {
  String _searchTerm = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final events = ref.watch(churchEventsProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: TextField(
            onChanged: (value) => setState(() => _searchTerm = value.trim()),
            decoration: InputDecoration(
              hintText: l10n.searchEvents,
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Expanded(
          child: events.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => _DirectoryMessage(
              icon: Icons.cloud_off_outlined,
              message: error.toString(),
              action: OutlinedButton(
                onPressed: () => ref.invalidate(churchEventsProvider),
                child: Text(l10n.tryAgain),
              ),
            ),
            data: (items) {
              final query = _searchTerm.toLowerCase();
              final filtered = items.where((event) {
                final searchable =
                    '${event.title} ${event.churchName} ${event.city}'
                        .toLowerCase();
                return searchable.contains(query);
              }).toList();

              return filtered.isEmpty
                  ? _DirectoryMessage(
                      icon: Icons.event_busy_outlined,
                      message: l10n.noEventsFound,
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      itemCount: filtered.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (context, index) => _EventCard(
                        event: filtered[index],
                        onTap: () =>
                            _showEventDetails(context, filtered[index]),
                      ),
                    );
            },
          ),
        ),
      ],
    );
  }

  void _showEventDetails(BuildContext context, ChurchEvent event) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event.title,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text('${event.churchName} · ${event.city}'),
              if (event.venue.isNotEmpty) Text(event.venue),
              const SizedBox(height: 14),
              Text(event.description),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChurchCard extends StatelessWidget {
  const _ChurchCard({required this.church, required this.onTap});

  final ChurchDirectoryItem church;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(Icons.church_outlined, color: theme.colorScheme.primary),
        ),
        title: Text(
          church.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          [
            church.city,
            church.region,
          ].where((part) => part.isNotEmpty).join(', '),
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event, required this.onTap});

  final ChurchEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final date = MaterialLocalizations.of(context)
        .formatMediumDate(event.startsAt.toLocal());

    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.secondaryContainer,
          child: Icon(
            Icons.event_available_outlined,
            color: theme.colorScheme.onSecondaryContainer,
          ),
        ),
        title: Text(
          event.title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text('$date · ${event.churchName} · ${event.city}'),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
      ),
    );
  }
}

class _DirectoryMessage extends StatelessWidget {
  const _DirectoryMessage({
    required this.icon,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: scheme.primaryContainer,
              child: Icon(icon, size: 36, color: scheme.primary),
            ),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            if (action != null) ...[const SizedBox(height: 14), action!],
          ],
        ),
      ),
    );
  }
}
