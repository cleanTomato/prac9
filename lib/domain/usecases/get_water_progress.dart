import 'package:prac9/domain/repositories/water_repository.dart';

class GetWaterProgress {
  final WaterRepository repository;

  GetWaterProgress(this.repository);

  Future<double> call(int dailyGoal) {
    return repository.getProgress(dailyGoal);
  }
}

