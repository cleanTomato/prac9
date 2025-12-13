import 'package:prac9/core/models/water_intake.dart';
import 'package:prac9/domain/repositories/water_repository.dart';

class AddWaterIntake {
  final WaterRepository repository;

  AddWaterIntake(this.repository);

  Future<void> call(WaterIntake intake) {
    return repository.addIntake(intake);
  }
}

