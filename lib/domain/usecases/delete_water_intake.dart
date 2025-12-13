import 'package:prac9/domain/repositories/water_repository.dart';

class DeleteWaterIntake {
  final WaterRepository repository;

  DeleteWaterIntake(this.repository);

  Future<void> call(String id) {
    return repository.deleteIntake(id);
  }
}

