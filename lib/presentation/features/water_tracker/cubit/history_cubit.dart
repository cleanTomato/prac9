import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prac9/core/di/service_locator.dart';
import 'package:prac9/core/models/water_intake.dart';
import 'package:prac9/domain/usecases/get_water_intakes.dart';
import 'package:prac9/domain/usecases/delete_water_intake.dart';

// Состояния
abstract class HistoryState {}

class HistoryInitial extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<WaterIntake> intakes;

  HistoryLoaded(this.intakes);
}

// Cubit
class HistoryCubit extends Cubit<HistoryState> {
  final GetWaterIntakes _getWaterIntakes = serviceLocator<GetWaterIntakes>();
  final DeleteWaterIntake _deleteWaterIntake = serviceLocator<DeleteWaterIntake>();

  HistoryCubit() : super(HistoryInitial()) {
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final intakes = await _getWaterIntakes();
      final sortedIntakes = List<WaterIntake>.from(intakes)
        ..sort((a, b) => b.time.compareTo(a.time));

      emit(HistoryLoaded(sortedIntakes));
    } catch (e) {
      // Handle error if needed
    }
  }

  Future<void> deleteIntake(String id) async {
    try {
      await _deleteWaterIntake(id);
      await _loadData();
    } catch (e) {
      // Handle error if needed
    }
  }
}

