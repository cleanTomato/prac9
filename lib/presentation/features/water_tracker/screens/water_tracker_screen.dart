import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:prac9/presentation/features/settings/cubit/settings_cubit.dart';
import 'package:prac9/presentation/features/water_tracker/cubit/water_tracker_cubit.dart';
import 'package:prac9/presentation/features/water_tracker/widgets/smart_water_button.dart';
import 'package:prac9/presentation/features/water_tracker/widgets/water_level_indicator.dart';
import 'package:prac9/presentation/features/water_tracker/widgets/progress_circle.dart';

class WaterTrackerScreen extends StatelessWidget {
  const WaterTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WaterTrackerCubit, WaterTrackerState>(
      builder: (context, state) {
        final waterCubit = context.read<WaterTrackerCubit>();
        final settingsCubit = context.read<SettingsCubit>();

        if (state is WaterTrackerLoaded) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Водный баланс'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.person),
                  onPressed: () => context.push('/profile'),
                  tooltip: 'Профиль',
                ),
                IconButton(
                  icon: const Icon(Icons.notifications),
                  onPressed: () => context.push('/reminders'),
                  tooltip: 'Напоминания',
                ),
                IconButton(
                  icon: const Icon(Icons.bar_chart),
                  onPressed: () => context.push('/statistics'),
                  tooltip: 'Статистика',
                ),
                IconButton(
                  icon: const Icon(Icons.history),
                  onPressed: () => context.push('/history'),
                  tooltip: 'История',
                ),
                IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: () => context.push('/settings'),
                  tooltip: 'Настройки',
                ),
              ],
            ),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ProgressCircle(
                        progress: state.progress,
                        current: state.totalIntake,
                        goal: state.dailyGoal,
                      ),
                      WaterLevelIndicator(progress: state.progress),
                    ],
                  ),

                  const SizedBox(height: 32),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Text(
                            'Сегодня',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatItem('Выпито', '${state.totalIntake} мл'),
                              _buildStatItem('До цели', '${state.dailyGoal - state.totalIntake} мл'),
                              _buildStatItem('Прогресс', '${(state.progress * 100).toStringAsFixed(0)}%'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  SmartWaterButton(
                    currentVolume: state.totalIntake,
                    dailyGoal: state.dailyGoal,
                    onPressed: () => context.push('/add'),
                  ),

                  const SizedBox(height: 32),

                ],
              ),
            ),
          );
        }

        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

}

