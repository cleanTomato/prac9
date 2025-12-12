import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prac9/features/water_tracker/domain/repositories/water_repository.dart';
import 'package:prac9/core/di/service_locator.dart';
import 'package:prac9/features/water_tracker/data/models/water_intake.dart';
import 'package:intl/intl.dart';

abstract class StatisticsState {}

class StatisticsLoading extends StatisticsState {}

class StatisticsLoaded extends StatisticsState {
  final int totalVolume;
  final int averageDaily;
  final int daysWithGoal;
  final List<int> weeklyChartData;
  final List<DrinkData> drinkDistributionData;
  final List<String> insights;

  StatisticsLoaded({
    required this.totalVolume,
    required this.averageDaily,
    required this.daysWithGoal,
    required this.weeklyChartData,
    required this.drinkDistributionData,
    required this.insights,
  });
}

class DrinkData {
  final String drinkType;
  final int volume;
  final int color;

  DrinkData(this.drinkType, this.volume, this.color);
}

class StatisticsCubit extends Cubit<StatisticsState> {
  final WaterRepository _waterRepository = serviceLocator<WaterRepository>();

  StatisticsCubit() : super(StatisticsLoading()) {
    _waterRepository.addListener(_onRepositoryChanged);
    _loadData();
  }

  void _loadData() {
    final intakes = _waterRepository.intakes;

    final totalVolume = intakes.fold(0, (sum, intake) => sum + intake.volume);
    final averageDaily = intakes.isNotEmpty ? totalVolume ~/ 30 : 0;
    final daysWithGoal = _calculateDaysWithGoal(intakes);

    final weeklyChartData = _createWeeklyChartData(intakes);
    final drinkDistributionData = _createDrinkDistributionData(intakes);
    final insights = _generateInsights(intakes);

    emit(StatisticsLoaded(
      totalVolume: totalVolume,
      averageDaily: averageDaily,
      daysWithGoal: daysWithGoal,
      weeklyChartData: weeklyChartData,
      drinkDistributionData: drinkDistributionData,
      insights: insights,
    ));
  }

  int _calculateDaysWithGoal(List<WaterIntake> intakes) {
    final dailyTotals = <String, int>{};

    for (final intake in intakes) {
      final dateKey = DateFormat('yyyy-MM-dd').format(intake.time);
      dailyTotals[dateKey] = (dailyTotals[dateKey] ?? 0) + intake.volume;
    }

    return dailyTotals.values.where((total) => total >= 2000).length;
  }

  List<int> _createWeeklyChartData(List<WaterIntake> intakes) {
    final dayTotals = List.filled(7, 0);

    for (final intake in intakes) {
      final dayIndex = intake.time.weekday - 1;
      dayTotals[dayIndex] += intake.volume;
    }

    return dayTotals;
  }

  List<DrinkData> _createDrinkDistributionData(List<WaterIntake> intakes) {
    final drinkTotals = <String, int>{};

    for (final intake in intakes) {
      drinkTotals[intake.drinkType] = (drinkTotals[intake.drinkType] ?? 0) + intake.volume;
    }

    final colors = [
      0xFF4285F4,
      0xFF34A853,
      0xFFEA4335,
      0xFFFBBC05,
      0xFF8E44AD,
      0xFFE67E22,
    ];

    final drinkEntries = drinkTotals.entries.toList();
    final drinkDistributionData = <DrinkData>[];

    for (int i = 0; i < drinkEntries.length; i++) {
      final entry = drinkEntries[i];
      drinkDistributionData.add(
        DrinkData(
          entry.key,
          entry.value,
          colors[i % colors.length],
        ),
      );
    }

    return drinkDistributionData;
  }

  List<String> _generateInsights(List<WaterIntake> intakes) {
    final insights = <String>[];

    if (intakes.isNotEmpty) {
      final hourCounts = List.filled(24, 0);
      for (final intake in intakes) {
        hourCounts[intake.time.hour]++;
      }
      final maxHour = hourCounts.indexOf(hourCounts.reduce((a, b) => a > b ? a : b));

      insights.add('Чаще всего вы пьёте в ${maxHour}:00');

      final weekendIntakes = intakes.where((i) => i.time.weekday >= 6).length;
      final weekdayIntakes = intakes.length - weekendIntakes;

      if (weekendIntakes < weekdayIntakes / 5 * 2) {
        insights.add('В выходные вы пьёте меньше, чем в будни');
      }

      final weeklyTotals = _createWeeklyChartData(intakes);
      final maxDayIndex = weeklyTotals.indexOf(weeklyTotals.reduce((a, b) => a > b ? a : b));
      final days = ['понедельник', 'вторник', 'среду', 'четверг', 'пятницу', 'субботу', 'воскресенье'];
      insights.add('Самый продуктивный день: ${days[maxDayIndex]}');
    }

    insights.add('Средний дневной объём: ${intakes.isNotEmpty ? intakes.fold(0, (sum, i) => sum + i.volume) ~/ 30 : 0} мл');

    return insights;
  }

  void _onRepositoryChanged() {
    _loadData();
  }

  @override
  Future<void> close() {
    _waterRepository.removeListener(_onRepositoryChanged);
    return super.close();
  }
}