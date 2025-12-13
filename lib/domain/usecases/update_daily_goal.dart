import 'package:prac9/domain/repositories/settings_repository.dart';

class UpdateDailyGoal {
  final SettingsRepository repository;

  UpdateDailyGoal(this.repository);

  Future<void> call(int goal) {
    return repository.updateDailyGoal(goal);
  }
}

