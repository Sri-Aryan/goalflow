import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/presentation/splash_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/home/presentation/home_dashboard.dart';
import '../../features/goals/presentation/create_goal_screen.dart';
import '../../features/goals/presentation/goal_details_screen.dart';
import '../../features/actions/presentation/create_action_screen.dart';
import '../../features/reflections/presentation/weekly_reflection_screen.dart';
import '../../features/schedule/presentation/schedule_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/password_reset_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login', // Set initial route to login
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) => const PasswordResetScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeDashboard(),
      ),
      GoRoute(
        path: '/create-goal',
        builder: (context, state) => const CreateGoalScreen(),
      ),
      GoRoute(
        path: '/goal/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return GoalDetailsScreen(goalId: id);
        },
      ),
      GoRoute(
        path: '/create-action',
        builder: (context, state) {
          final goalId = state.extra as int;
          return CreateActionScreen(goalId: goalId);
        },
      ),
      GoRoute(
        path: '/reflection',
        builder: (context, state) => const WeeklyReflectionScreen(),
      ),
      GoRoute(
        path: '/schedule',
        builder: (context, state) => const ScheduleScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
