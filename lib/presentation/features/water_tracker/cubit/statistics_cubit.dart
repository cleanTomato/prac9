import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prac9/core/di/service_locator.dart';
import 'package:prac9/core/models/water_intake.dart';
import 'package:prac9/domain/usecases/get_water_intakes.dart';
import 'package:prac9/domain/usecases/get_total_intake.dart';
import 'package:prac9/domain/usecases/get_water_progress.dart';
import 'package:prac9/domain/usecases/get_settings.dart';
import 'package:prac9/domain/repositories/settings_repository.dart';

abstract class StatisticsState {}

class StatisticsInitial extends StatisticsState {}

class StatisticsLoaded extends StatisticsState {
  final List<WaterIntake> intakes;
  final int totalIntake;
  final int dailyGoal;
  final double progress;
  final Map<String, int> drinkStats;

  StatisticsLoaded({
    required this.intakes,
    required this.totalIntake,
    required this.dailyGoal,
    required this.progress,
    required this.drinkStats,
  });
}

// Cubit
class StatisticsCubit extends Cubit<StatisticsState> {
  final GetWaterIntakes _getWaterIntakes = serviceLocator<GetWaterIntakes>();
  final GetTotalIntake _getTotalIntake = serviceLocator<GetTotalIntake>();
  final GetWaterProgress _getWaterProgress = serviceLocator<GetWaterProgress>();
  final GetSettings _getSettings = serviceLocator<GetSettings>();
  final SettingsRepository _settingsRepository = serviceLocator<SettingsRepository>();

  StatisticsCubit() : super(StatisticsInitial()) {
    _settingsRepository.addListener(_onDataChanged);
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final intakes = await _getWaterIntakes();
      final totalIntake = await _getTotalIntake();
      final settings = await _getSettings();
      final progress = await _getWaterProgress(settings.dailyGoal);
      final drinkStats = _calculateDrinkStats(intakes);

      emit(StatisticsLoaded(
        intakes: intakes,
        totalIntake: totalIntake,
        dailyGoal: settings.dailyGoal,
        progress: progress,
        drinkStats: drinkStats,
      ));
    } catch (e) {
      // Handle error if needed
    }
  }

  Map<String, int> _calculateDrinkStats(List<WaterIntake> intakes) {
    final stats = <String, int>{};
    for (final intake in intakes) {
      stats[intake.drinkType] = (stats[intake.drinkType] ?? 0) + intake.volume;
    }
    return stats;
  }

  void _onDataChanged() {
    _loadData();
  }

  @override
  Future<void> close() {
    _settingsRepository.removeListener(_onDataChanged);
    return super.close();
  }
}

