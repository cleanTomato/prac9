import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prac9/core/di/service_locator.dart';
import 'package:prac9/domain/usecases/get_settings.dart';
import 'package:prac9/domain/usecases/update_daily_goal.dart';
import 'package:prac9/domain/usecases/toggle_dark_mode.dart';
import 'package:prac9/domain/usecases/reset_settings.dart';
import 'package:prac9/domain/repositories/settings_repository.dart';

// Состояния
abstract class SettingsState {}

class SettingsInitial extends SettingsState {}

class SettingsLoaded extends SettingsState {
  final int dailyGoal;
  final bool isDarkMode;
  final String goalText;
  final bool isGoalValid;

  SettingsLoaded({
    required this.dailyGoal,
    required this.isDarkMode,
    required this.goalText,
    required this.isGoalValid,
  });
}

// Cubit
class SettingsCubit extends Cubit<SettingsState> {
  final GetSettings _getSettings = serviceLocator<GetSettings>();
  final UpdateDailyGoal _updateDailyGoal = serviceLocator<UpdateDailyGoal>();
  final ToggleDarkMode _toggleDarkMode = serviceLocator<ToggleDarkMode>();
  final ResetSettings _resetSettings = serviceLocator<ResetSettings>();
  final SettingsRepository _repository = serviceLocator<SettingsRepository>();

  SettingsCubit() : super(SettingsInitial()) {
    _repository.addListener(_onRepositoryChanged);
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final settings = await _getSettings();
      emit(SettingsLoaded(
        dailyGoal: settings.dailyGoal,
        isDarkMode: settings.isDarkMode,
        goalText: settings.dailyGoal.toString(),
        isGoalValid: true,
      ));
    } catch (e) {
      // Handle error if needed
    }
  }

  void _onRepositoryChanged() {
    _loadData();
  }

  void updateGoalText(String text) {
    final currentState = state as SettingsLoaded;
    final goal = int.tryParse(text);
    final isValid = goal != null && goal > 0;

    emit(SettingsLoaded(
      dailyGoal: currentState.dailyGoal,
      isDarkMode: currentState.isDarkMode,
      goalText: text,
      isGoalValid: isValid,
    ));
  }

  Future<void> submitGoal() async {
    final currentState = state as SettingsLoaded;
    final goal = int.tryParse(currentState.goalText);

    if (goal != null && goal > 0) {
      await _updateDailyGoal(goal);
    }
  }

  Future<void> toggleDarkMode() async {
    await _toggleDarkMode();
  }

  Future<void> resetToDefault() async {
    await _resetSettings();
    await _loadData();
  }

  Future<bool> get isDarkMode async {
    final settings = await _getSettings();
    return settings.isDarkMode;
  }

  @override
  Future<void> close() {
    _repository.removeListener(_onRepositoryChanged);
    return super.close();
  }
}

