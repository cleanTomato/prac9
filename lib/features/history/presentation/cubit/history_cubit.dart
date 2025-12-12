import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prac9/features/water_tracker/data/models/water_intake.dart';
import 'package:prac9/features/water_tracker/domain/repositories/water_repository.dart';
import 'package:prac9/core/di/service_locator.dart';
import 'package:intl/intl.dart';

class DayIntakeGroup {
  final DateTime date;
  final List<WaterIntake> intakes;
  final int totalVolume;
  final bool goalReached;

  DayIntakeGroup({
    required this.date,
    required this.intakes,
    required this.totalVolume,
    required this.goalReached,
  });
}

abstract class HistoryState {
  List<DayIntakeGroup> get groupedIntakes;
  DateTime? get selectedDate;
  int get dailyTotal;
  String get selectedPeriod;
  String get selectedDrinkType;
}

class HistoryLoading extends HistoryState {
  @override
  List<DayIntakeGroup> get groupedIntakes => [];

  @override
  DateTime? get selectedDate => null;

  @override
  int get dailyTotal => 0;

  @override
  String get selectedPeriod => 'day';

  @override
  String get selectedDrinkType => 'all';
}

class HistoryLoaded extends HistoryState {
  @override
  final List<DayIntakeGroup> groupedIntakes;
  @override
  final DateTime? selectedDate;
  @override
  final int dailyTotal;
  @override
  final String selectedPeriod;
  @override
  final String selectedDrinkType;

  HistoryLoaded({
    required this.groupedIntakes,
    required this.selectedDate,
    required this.dailyTotal,
    required this.selectedPeriod,
    required this.selectedDrinkType,
  });

  HistoryLoaded copyWith({
    List<DayIntakeGroup>? groupedIntakes,
    DateTime? selectedDate,
    int? dailyTotal,
    String? selectedPeriod,
    String? selectedDrinkType,
  }) {
    return HistoryLoaded(
      groupedIntakes: groupedIntakes ?? this.groupedIntakes,
      selectedDate: selectedDate ?? this.selectedDate,
      dailyTotal: dailyTotal ?? this.dailyTotal,
      selectedPeriod: selectedPeriod ?? this.selectedPeriod,
      selectedDrinkType: selectedDrinkType ?? this.selectedDrinkType,
    );
  }
}

class HistoryCubit extends Cubit<HistoryState> {
  final WaterRepository _waterRepository = serviceLocator<WaterRepository>();

  HistoryCubit() : super(HistoryLoading()) {
    _waterRepository.addListener(_onRepositoryChanged);
    _loadData();
  }

  void _loadData() {
    final intakes = _waterRepository.intakes;
    final now = DateTime.now();

    final groupedMap = <String, List<WaterIntake>>{};

    for (final intake in intakes) {
      final dateKey = DateFormat('yyyy-MM-dd').format(intake.time);
      groupedMap.putIfAbsent(dateKey, () => []).add(intake);
    }

    final groups = groupedMap.entries.map((entry) {
      final date = DateFormat('yyyy-MM-dd').parse(entry.key);
      final totalVolume = entry.value.fold(0, (sum, intake) => sum + intake.volume);

      return DayIntakeGroup(
        date: date,
        intakes: entry.value,
        totalVolume: totalVolume,
        goalReached: totalVolume >= 2000,
      );
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));

    emit(HistoryLoaded(
      groupedIntakes: groups,
      selectedDate: now,
      dailyTotal: _calculateDailyTotal(now, intakes),
      selectedPeriod: 'day',
      selectedDrinkType: 'all',
    ));
  }

  int _calculateDailyTotal(DateTime date, List<WaterIntake> intakes) {
    final dayIntakes = intakes.where((intake) =>
    intake.time.year == date.year &&
        intake.time.month == date.month &&
        intake.time.day == date.day
    );

    return dayIntakes.fold(0, (sum, intake) => sum + intake.volume);
  }

  void _onRepositoryChanged() {
    _loadData();
  }

  void selectDate(DateTime date) {
    if (state is HistoryLoaded) {
      final current = state as HistoryLoaded;
      final intakes = _waterRepository.intakes;

      emit(current.copyWith(
        selectedDate: date,
        dailyTotal: _calculateDailyTotal(date, intakes),
      ));
    }
  }

  void changePeriod(String period) {
    if (state is HistoryLoaded) {
      final current = state as HistoryLoaded;
      emit(current.copyWith(selectedPeriod: period));
    }
  }

  void changeDrinkType(String drinkType) {
    if (state is HistoryLoaded) {
      final current = state as HistoryLoaded;
      emit(current.copyWith(selectedDrinkType: drinkType));
    }
  }

  @override
  Future<void> close() {
    _waterRepository.removeListener(_onRepositoryChanged);
    return super.close();
  }
}