import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/community/presentation/community_screen.dart';
import '../../features/bible/presentation/bible_screen.dart';
import '../../features/ai/presentation/screens/bethel_ai_screen.dart';
import '../../features/bookmarks/presentation/screens/bookmarks_notes_screen.dart';
import '../../features/churches/presentation/screens/church_events_screen.dart';
import '../../features/devotion/presentation/screens/daily_devotion_screen.dart';
import '../../features/growth/presentation/screens/growth_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/learning/presentation/screens/learning_hub_screen.dart';
import '../../features/more/presentation/more_screen.dart';
import '../../features/prayer/presentation/prayer_screen.dart';
import '../../features/worship/presentation/worship_screen.dart';
import '../../shared/widgets/app_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: HomeScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/bible',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: BibleScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/prayer',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: PrayerScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/worship',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: WorshipScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/community',
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: CommunityScreen()),
              ),
            ],
          ),
        ],
      ),
      GoRoute(path: '/more', builder: (context, state) => const MoreScreen()),
      GoRoute(
        path: '/growth',
        builder: (context, state) => const GrowthScreen(),
      ),
      GoRoute(
        path: '/reading-plans',
        builder: (context, state) =>
            const GrowthScreen(showReadingPlansOnly: true),
      ),
      GoRoute(
        path: '/devotion',
        builder: (context, state) => const DailyDevotionScreen(),
      ),
      GoRoute(
        path: '/learning/:category',
        builder: (context, state) =>
            LearningHubScreen(category: state.pathParameters['category']!),
      ),
      GoRoute(
        path: '/learning/:category/:slug',
        builder: (context, state) => LearningLessonScreen(
          category: state.pathParameters['category']!,
          slug: state.pathParameters['slug']!,
        ),
      ),
      GoRoute(
        path: '/bookmarks',
        builder: (context, state) => const BookmarksNotesScreen(),
      ),
      GoRoute(
        path: '/churches',
        builder: (context, state) => const ChurchEventsScreen(),
      ),
      GoRoute(path: '/ai', builder: (context, state) => const BethelAiScreen()),
    ],
  );
});
