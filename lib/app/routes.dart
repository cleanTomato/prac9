import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prac9/presentation/features/auth/screens/auth_screen.dart';
import 'package:prac9/presentation/features/profile/screens/profile_screen.dart';
import 'package:prac9/presentation/features/settings/cubit/settings_cubit.dart';
import 'package:prac9/presentation/features/water_tracker/screens/water_tracker_screen.dart';
import 'package:prac9/presentation/features/water_tracker/screens/add_intake_screen.dart';
import 'package:prac9/presentation/features/statistics/screens/statistics_screen.dart';
import 'package:prac9/presentation/features/history/screens/history_screen.dart';
import 'package:prac9/presentation/features/reminders/screens/reminders_screen.dart';
import 'package:prac9/presentation/features/settings/screens/settings_screen.dart';
import 'package:prac9/presentation/features/water_tracker/cubit/water_tracker_cubit.dart';
import 'package:prac9/presentation/features/water_tracker/cubit/add_intake_cubit.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: '/auth',
    routes: <RouteBase>[
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (context, state) => const AuthScreen(),
      ),

      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => MultiBlocProvider(
          providers: [
            BlocProvider<WaterTrackerCubit>(
              create: (context) => WaterTrackerCubit(),
            ),
            BlocProvider<SettingsCubit>(
              create: (context) => SettingsCubit(),
            ),
          ],
          child: const WaterTrackerScreen(),
        ),
        routes: <RouteBase>[
          GoRoute(
            path: 'profile',
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),

          GoRoute(
            path: 'reminders',
            name: 'reminders',
            builder: (context, state) => const RemindersScreen(),
          ),

          GoRoute(
            path: 'add',
            name: 'add',
            builder: (context, state) => BlocProvider(
              create: (context) => AddIntakeCubit(),
              child: const AddIntakeScreen(),
            ),
          ),

          GoRoute(
            path: 'statistics',
            name: 'statistics',
            builder: (context, state) => const StatisticsScreen(),
          ),

          GoRoute(
            path: 'history',
            name: 'history',
            builder: (context, state) => const HistoryScreen(),
          ),

          GoRoute(
            path: 'settings',
            name: 'settings',
            builder: (context, state) => BlocProvider(
              create: (context) => SettingsCubit(),
              child: const SettingsScreen(),
            ),
          ),
        ],
      ),
    ],
  );
}