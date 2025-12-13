import 'package:prac9/domain/repositories/water_repository.dart';

class GetTotalIntake {
  final WaterRepository repository;

  GetTotalIntake(this.repository);

  Future<int> call() {
    return repository.getTotalIntake();
  }
}

