import 'package:prac9/data/dtos/water_intake_dto.dart';

/// Локальный источник данных для работы с водным балансом
abstract class WaterLocalDataSource {
  /// Получить все записи
  Future<List<WaterIntakeDto>> getIntakes();

  /// Сохранить запись
  Future<void> saveIntake(WaterIntakeDto intake);

  /// Удалить запись
  Future<void> deleteIntake(String id);

  /// Очистить все записи
  Future<void> clearAll();
}

/// Реализация локального источника данных (in-memory)
class WaterLocalDataSourceImpl implements WaterLocalDataSource {
  final List<WaterIntakeDto> _intakes = [];

  @override
  Future<List<WaterIntakeDto>> getIntakes() async {
    return List.unmodifiable(_intakes);
  }

  @override
  Future<void> saveIntake(WaterIntakeDto intake) async {
    _intakes.add(intake);
  }

  @override
  Future<void> deleteIntake(String id) async {
    _intakes.removeWhere((intake) => intake.id == id);
  }

  @override
  Future<void> clearAll() async {
    _intakes.clear();
  }
}

