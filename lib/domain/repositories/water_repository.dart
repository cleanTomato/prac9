import 'package:prac9/core/models/water_intake.dart';

/// Интерфейс репозитория для работы с водным балансом
abstract class WaterRepository {
  /// Получить все записи о потреблении воды
  Future<List<WaterIntake>> getIntakes();

  /// Добавить запись о потреблении воды
  Future<void> addIntake(WaterIntake intake);

  /// Удалить запись о потреблении воды
  Future<void> deleteIntake(String id);

  /// Получить общий объем выпитой воды с учетом коэффициентов напитков
  Future<int> getTotalIntake();

  /// Получить прогресс относительно дневной цели (от 0.0 до 1.0)
  Future<double> getProgress(int dailyGoal);
}

