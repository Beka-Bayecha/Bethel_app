import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../generated/l10n/app_localizations.dart';

class BethelAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BethelAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.showBackButton = false,
  });

  final String title;
  final String? subtitle;
  final bool showBackButton;

  @override
  Size get preferredSize => Size.fromHeight(subtitle == null ? 68 : 80);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 12, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (showBackButton) ...[
            IconButton(
              tooltip: l10n.back,
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back),
            ),
            const SizedBox(width: 4),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          ),
          Tooltip(
            message: l10n.more,
            child: FilledButton.tonalIcon(
              onPressed: () => context.push('/more'),
              icon: const Icon(Icons.grid_view_rounded, size: 18),
              label: Text(
                l10n.more,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, 48),
                padding: const EdgeInsets.symmetric(horizontal: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
