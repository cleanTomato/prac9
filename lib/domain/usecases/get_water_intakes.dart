import 'package:prac9/core/models/water_intake.dart';
import 'package:prac9/domain/repositories/water_repository.dart';

class GetWaterIntakes {
  final WaterRepository repository;

  GetWaterIntakes(this.repository);

  Future<List<WaterIntake>> call() {
    return repository.getIntakes();
  }
}

