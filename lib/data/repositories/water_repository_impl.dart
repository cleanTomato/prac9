import 'package:prac9/core/constants/drink_types.dart';
import 'package:prac9/core/models/water_intake.dart';
import 'package:prac9/data/datasources/water_local_datasource.dart';
import 'package:prac9/data/mappers/water_intake_mapper.dart';
import 'package:prac9/domain/repositories/water_repository.dart';

class WaterRepositoryImpl implements WaterRepository {
  final WaterLocalDataSource dataSource;

  WaterRepositoryImpl(this.dataSource);

  @override
  Future<List<WaterIntake>> getIntakes() async {
    final dtos = await dataSource.getIntakes();
    return WaterIntakeMapper.fromDtoList(dtos);
  }

  @override
  Future<void> addIntake(WaterIntake intake) async {
    final dto = WaterIntakeMapper.toDto(intake);
    await dataSource.saveIntake(dto);
  }

  @override
  Future<void> deleteIntake(String id) async {
    await dataSource.deleteIntake(id);
  }

  @override
  Future<int> getTotalIntake() async {
    final intakes = await getIntakes();
    return intakes.fold<int>(0, (sum, intake) {
      final drink = DrinkTypes.allTypes.firstWhere(
        (d) => d.id == intake.drinkType,
        orElse: () => DrinkTypes.allTypes.first,
      );
      return sum + intake.calculateEffectiveVolume(drink.coefficient);
    });
  }

  @override
  Future<double> getProgress(int dailyGoal) async {
    final totalIntake = await getTotalIntake();
    return dailyGoal > 0 ? totalIntake / dailyGoal : 0.0;
  }
}

