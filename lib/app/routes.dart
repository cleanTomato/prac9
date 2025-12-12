import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prac9/features/auth/presentation/screens/auth_screen.dart';
import 'package:prac9/features/profile/presentation/screens/profile_screen.dart';
import 'package:prac9/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:prac9/features/water_tracker/presentation/screens/water_tracker_screen.dart';
import 'package:prac9/features/water_tracker/presentation/screens/add_intake_screen.dart';
import 'package:prac9/features/statistics/presentation/screens/statistics_screen.dart';
import 'package:prac9/features/history/presentation/screens/history_screen.dart';
import 'package:prac9/features/reminders/presentation/screens/reminders_screen.dart';
import 'package:prac9/features/settings/presentation/screens/settings_screen.dart';
import 'package:prac9/features/water_tracker/presentation/cubits/water_tracker_cubit.dart';
import 'package:prac9/features/water_tracker/presentation/cubits/add_intake_cubit.dart';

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