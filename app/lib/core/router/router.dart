import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/auth_provider.dart';
import '../../features/auth/screens/language_screen.dart';
import '../../features/auth/screens/phone_otp_screen.dart';
import '../../features/auth/screens/baby_details_screen.dart';
import '../../features/botttom/main_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/cry/cry_analyzer_screen.dart';
import '../../features/sleep/sleep_tracker_screen.dart';
import '../../features/growth/growth_chart_screen.dart';
import '../../features/sleep/sleep_analysis_screen.dart';
import '../../features/sleep/sleep_prediction_screen.dart';
import '../../features/splash/splash_view.dart';
import '../../features/subscription/paywall_screen.dart';
import '../../features/subscription/premium_gate.dart';
import '../../features/tracker/tracker_screen.dart';
import '../../features/tracker/history_screen.dart';
import '../../features/tracker/breastfeeding_screen.dart';
import '../../features/tracker/water_tracker_screen.dart';
import '../../features/reminders/reminders_screen.dart';
import '../../features/reminders/add_reminder_screen.dart';
import '../../features/community/community_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/profile/settings_screen.dart';
import '../../features/profile/user_profile_screen.dart';
import '../../features/vaccination/vaccination_screen.dart';
import '../../features/memories/memories_screen.dart';
import '../../features/sounds/sounds_screen.dart';
import '../../features/tips/help_tips_screen.dart';
import '../../features/tips/myth_busters_screen.dart';
import '../../features/tips/diet_chart_screen.dart';
import '../../features/tips/helpful_videos_screen.dart';
import '../../features/tips/reassurance_screen.dart';
import '../../features/home/all_tools_screen.dart';
import '../../features/milestones/milestones_screen.dart';
import '../../features/home/search_screen.dart';
import '../../features/home/notifications_screen.dart';
import '../../features/admin/admin_screen.dart';
import '../../features/ehr/ehr_screen.dart';
import '../../features/logs/logs_screen.dart';
import '../../shared/widgets/shell_scaffold.dart';
import '../../shared/widgets/update_required_screen.dart';
import '../services/app_update_service.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.onDispose(refresh.dispose);
  ref.listen<AuthState>(authProvider, (_, __) => refresh.value++);
  ref.listen<AppUpdateStatus>(appUpdateStatusProvider, (_, __) => refresh.value++);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refresh,

    redirect: (context, state) {
      final update = ref.read(appUpdateStatusProvider);
      if (update.required) {
        return state.matchedLocation == '/update-required'
            ? null
            : '/update-required';
      }

      final auth = ref.read(authProvider);
      if (auth.loading) return null;

      final loggedIn = auth.isAuthenticated;
      final isSplashing = state.matchedLocation == '/splash';

      final onAuth = state.matchedLocation.startsWith('/auth')
      ;

      if (!loggedIn) {
        if (isSplashing || (!onAuth)) return '/language';
        return null;
      } else {
        if (isSplashing || onAuth) return '/main';
        return null;
      }
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/update-required',
        builder: (context, state) {
          final s = ref.read(appUpdateStatusProvider);
          return UpdateRequiredScreen(
            storeUrl: s.storeUrl,
            message: s.message,
          );
        },
      ),
      GoRoute(path: '/language', builder: (_, __) => const LanguageScreen()),
      GoRoute(path: '/auth', builder: (_, __) => const PhoneOtpScreen()),
      GoRoute(path: '/main', builder: (_, __) => const MainScreen()),
      GoRoute(path: '/baby-details', builder: (_, __) => const BabyDetailsScreen()),
          GoRoute(
            path: '/home',
            pageBuilder: (context, state) => const MaterialPage(
              child: HomeScreen(),
            ),
          ),
          GoRoute(
            path: '/cry',
            pageBuilder: (context, state) => MaterialPage(
              key: const ValueKey('cry_page'),
              child: const PremiumGate(child: CryAnalyzerScreen()),
            ),
          ),
          GoRoute(
            path: '/sleep',
            pageBuilder: (context, state) => MaterialPage(
              key: const ValueKey('sleep_page'),
              child: const PremiumGate(child: SleepPredictionScreen()),
            ),
          ),
          GoRoute(
            path: '/reminders',
            pageBuilder: (context, state) => MaterialPage(
              key: const ValueKey('reminders_page'),
              child: const RemindersScreen(),
            ),
          ),
          GoRoute(
            path: '/profile',
            pageBuilder: (context, state) => MaterialPage(
              key: const ValueKey('profile_page'),
              child: const ProfileScreen(),
            ),
          ),

      GoRoute(
        path: '/tracker',
        builder: (_, state) => TrackerScreen(autoOpenSleep: state.extra == true),
      ),
      GoRoute(path: '/history', builder: (_, __) => const HistoryScreen()),
      GoRoute(path: '/breastfeeding', builder: (_, __) => const BreastfeedingScreen()),
      GoRoute(path: '/water', builder: (_, __) => const WaterTrackerScreen()),
      GoRoute(path: '/sleep-tracker', builder: (_, __) => const SleepTrackerScreen()),
      GoRoute(path: '/sleep-analysis', builder: (_, __) => const SleepAnalysisScreen()),
      GoRoute(path: '/growth-chart', builder: (_, __) => const PremiumGate(child: GrowthChartScreen())),
      GoRoute(path: '/add-reminder', builder: (_, __) => const AddReminderScreen()),
      GoRoute(path: '/community', builder: (_, __) => const CommunityScreen()),
      GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
      GoRoute(path: '/user-profile', builder: (_, __) => const UserProfileScreen()),
      GoRoute(path: '/vaccination', builder: (_, __) => const VaccinationScreen()),
      GoRoute(path: '/memories', builder: (_, __) => const MemoriesScreen()),
      GoRoute(path: '/sounds', builder: (_, __) => const SoundsScreen()),
      GoRoute(path: '/tips', builder: (_, __) => const HelpTipsScreen()),
      GoRoute(path: '/myths', builder: (_, __) => const MythBustersScreen()),
      GoRoute(path: '/diet', builder: (_, __) => const DietChartScreen()),
      GoRoute(path: '/videos', builder: (_, __) => const HelpfulVideosScreen()),
      GoRoute(path: '/reassurance', builder: (_, __) => const ReassuranceScreen()),
      GoRoute(path: '/tools', builder: (_, __) => const AllToolsScreen()),
      GoRoute(path: '/search', builder: (_, __) => const SearchScreen()),
      GoRoute(path: '/notifications', builder: (_, __) => const NotificationsScreen()),
      GoRoute(path: '/admin', builder: (_, __) => const AdminScreen()),
      GoRoute(path: '/ehr', builder: (_, __) => const PremiumGate(child: EhrScreen())),
      GoRoute(path: '/premium', builder: (_, __) => const PaywallScreen()),
      GoRoute(path: '/milestones', builder: (_, __) => const MilestonesScreen()),
      GoRoute(path: '/logs', builder: (_, __) => const LogsScreen()),
    ],
  );
});
