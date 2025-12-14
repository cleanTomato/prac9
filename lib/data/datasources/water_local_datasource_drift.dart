import 'package:prac9/data/database/app_database.dart';
import 'package:prac9/data/dtos/water_intake_dto.dart';
import 'package:prac9/data/datasources/interfaces.dart';

class WaterLocalDataSourceDrift implements WaterLocalDataSource {
  final AppDatabase _database;

  WaterLocalDataSourceDrift(this._database);

  @override
  Future<List<WaterIntakeDto>> getIntakes() async {
    try {
      final waterIntakes = await _database.getAllWaterIntakes();
      return waterIntakes.map((e) => WaterIntakeDto(
        id: e.id,
        volume: e.volume,
        drinkType: e.drinkType,
        time: e.time.toIso8601String(),
      )).toList();
    } catch (e) {
      print('❌ Ошибка при получении записей о воде: $e');
      return [];
    }
  }

  @override
  Future<void> saveIntake(WaterIntakeDto intake) async {
    try {
      final item = WaterIntake(
        id: intake.id,
        volume: intake.volume,
        drinkType: intake.drinkType,
        time: DateTime.parse(intake.time),
      );

      final existing = await _database.getWaterIntakeById(intake.id);
      if (existing != null) {
        await _database.updateWaterIntake(item);
      } else {
        await _database.insertWaterIntake(item);
      }
      print('✅ Запись о воде сохранена: ${intake.volume} мл, ${intake.drinkType}');
    } catch (e) {
      print('❌ Ошибка при сохранении записи о воде: $e');
      throw Exception('Не удалось сохранить запись: $e');
    }
  }

  @override
  Future<void> deleteIntake(String id) async {
    try {
      final result = await _database.deleteWaterIntake(id);
      print('✅ Удалено записей о воде: $result');
    } catch (e) {
      print('❌ Ошибка при удалении записи о воде: $e');
      throw Exception('Не удалось удалить запись: $e');
    }
  }

  @override
  Future<void> clearAll() async {
    try {
      await _database.clearAllWaterIntakes();
      print('✅ Все записи о воде очищены');
    } catch (e) {
      print('❌ Ошибка при очистке записей о воде: $e');
      throw Exception('Не удалось очистить записи: $e');
    }
  }

  // Дополнительные методы
  Future<List<WaterIntakeDto>> getIntakesByDate(DateTime date) async {
    try {
      final waterIntakes = await _database.getWaterIntakesByDate(date);
      return waterIntakes.map((e) => WaterIntakeDto(
        id: e.id,
        volume: e.volume,
        drinkType: e.drinkType,
        time: e.time.toIso8601String(),
      )).toList();
    } catch (e) {
      print('❌ Ошибка при получении записей по дате: $e');
      return [];
    }
  }

  Future<int> getTotalIntakeByDate(DateTime date) async {
    try {
      final List<WaterIntakeDto> intakes = await getIntakesByDate(date);
      // Исправлено: явное приведение типа
      final total = intakes.fold<int>(0, (int sum, WaterIntakeDto intake) {
        return sum + intake.volume;
      });
      return total;
    } catch (e) {
      print('❌ Ошибка при расчете общего объема: $e');
      return 0;
    }
  }
}