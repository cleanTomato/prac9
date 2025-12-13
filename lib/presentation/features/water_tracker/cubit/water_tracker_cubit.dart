import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prac9/core/di/service_locator.dart';
import 'package:prac9/core/models/water_intake.dart';
import 'package:prac9/domain/usecases/add_water_intake.dart';
import 'package:prac9/domain/usecases/delete_water_intake.dart';
import 'package:prac9/domain/usecases/get_water_intakes.dart';
import 'package:prac9/domain/usecases/get_total_intake.dart';
import 'package:prac9/domain/usecases/get_water_progress.dart';
import 'package:prac9/domain/usecases/get_settings.dart';
import 'package:prac9/domain/repositories/settings_repository.dart';

// Состояния
abstract class WaterTrackerState {}

class WaterTrackerInitial extends WaterTrackerState {}

class WaterTrackerLoaded extends WaterTrackerState {
  final List<WaterIntake> intakes;
  final int totalIntake;
  final double progress;
  final int dailyGoal;

  WaterTrackerLoaded({
    required this.intakes,
    required this.totalIntake,
    required this.progress,
    required this.dailyGoal,
  });
}

class WaterTrackerError extends WaterTrackerState {
  final String message;
  WaterTrackerError(this.message);
}

// Cubit
class WaterTrackerCubit extends Cubit<WaterTrackerState> {
  final GetWaterIntakes _getWaterIntakes = serviceLocator<GetWaterIntakes>();
  final GetTotalIntake _getTotalIntake = serviceLocator<GetTotalIntake>();
  final GetWaterProgress _getWaterProgress = serviceLocator<GetWaterProgress>();
  final GetSettings _getSettings = serviceLocator<GetSettings>();
  final AddWaterIntake _addWaterIntake = serviceLocator<AddWaterIntake>();
  final DeleteWaterIntake _deleteWaterIntake = serviceLocator<DeleteWaterIntake>();
  final SettingsRepository _settingsRepository = serviceLocator<SettingsRepository>();

  WaterTrackerCubit() : super(WaterTrackerInitial()) {
    _settingsRepository.addListener(_onSettingsChanged);
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final intakes = await _getWaterIntakes();
      final totalIntake = await _getTotalIntake();
      final settings = await _getSettings();
      final progress = await _getWaterProgress(settings.dailyGoal);

      emit(WaterTrackerLoaded(
        intakes: intakes,
        totalIntake: totalIntake,
        progress: progress,
        dailyGoal: settings.dailyGoal,
      ));
    } catch (e) {
      emit(WaterTrackerError(e.toString()));
    }
  }

  void _onSettingsChanged() {
    _loadData();
  }

  Future<void> addIntake(WaterIntake intake) async {
    try {
      await _addWaterIntake(intake);
      await _loadData();
    } catch (e) {
      emit(WaterTrackerError(e.toString()));
    }
  }

  Future<void> deleteIntake(String id) async {
    try {
      await _deleteWaterIntake(id);
      await _loadData();
    } catch (e) {
      emit(WaterTrackerError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _settingsRepository.removeListener(_onSettingsChanged);
    return super.close();
  }
}
