import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:prac9/features/history/presentation/cubit/history_cubit.dart';
import 'package:prac9/features/water_tracker/data/models/water_intake.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HistoryCubit(),
      child: const _HistoryScreenContent(),
    );
  }
}

class _HistoryScreenContent extends StatefulWidget {
  const _HistoryScreenContent();

  @override
  State<_HistoryScreenContent> createState() => _HistoryScreenContentState();
}

class _HistoryScreenContentState extends State<_HistoryScreenContent> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HistoryCubit, HistoryState>(
      builder: (context, state) {
        final cubit = context.read<HistoryCubit>();

        return Scaffold(
          appBar: AppBar(
            title: const Text('История'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.filter_alt),
                onPressed: () => _showFilterDialog(context, state, cubit),
                tooltip: 'Фильтры',
              ),
              IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () {
                  setState(() {
                    _focusedDay = DateTime.now();
                    _selectedDay = DateTime.now();
                  });
                  cubit.selectDate(DateTime.now());
                },
                tooltip: 'Сегодня',
              ),
            ],
          ),
          body: Column(
            children: [
              Card(
                margin: const EdgeInsets.all(16),
                child: TableCalendar(
                  firstDay: DateTime.now().subtract(const Duration(days: 365)),
                  lastDay: DateTime.now().add(const Duration(days: 30)),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                    cubit.selectDate(selectedDay);
                  },
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                  },
                  calendarStyle: const CalendarStyle(
                    todayDecoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    selectedDecoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Chip(
                      label: Text(_getPeriodText(state)),
                      backgroundColor: Colors.blue[50],
                    ),
                    if (state.selectedDate != null)
                      Text(
                        'Итого: ${state.dailyTotal} мл',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Expanded(
                child: state.groupedIntakes.isEmpty
                    ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.water_drop_outlined, size: 64, color: Colors.grey),
                      SizedBox(height: 16),
                      Text('Нет записей за выбранный период'),
                    ],
                  ),
                )
                    : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.groupedIntakes.length,
                  itemBuilder: (context, index) {
                    final group = state.groupedIntakes[index];
                    return _buildDayGroup(context, group);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _getPeriodText(HistoryState state) {
    switch (state.selectedPeriod) {
      case 'day':
        return 'День';
      case 'week':
        return 'Неделя';
      case 'month':
        return 'Месяц';
      default:
        return 'Все время';
    }
  }

  Widget _buildDayGroup(BuildContext context, DayIntakeGroup group) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('dd MMMM yyyy').format(group.date),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${group.totalVolume} мл',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.blue[700],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...group.intakes.map((intake) => _buildIntakeRow(intake)).toList(),
            const SizedBox(height: 8),
            Text(
              'Дневная цель: ${group.goalReached ? '✅ Достигнута' : '❌ Не достигнута'}',
              style: TextStyle(
                color: group.goalReached ? Colors.green : Colors.red,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntakeRow(WaterIntake intake) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.blue[50],
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.water_drop, color: Colors.blue),
      ),
      title: Text('${intake.volume} мл'),
      subtitle: Text(
        DateFormat.Hm().format(intake.time),
        style: const TextStyle(fontSize: 12),
      ),
      trailing: Text(
        intake.drinkType,
        style: TextStyle(
          color: Colors.grey[600],
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  void _showFilterDialog(BuildContext context, HistoryState state, HistoryCubit cubit) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Фильтры'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Период:'),
            DropdownButton<String>(
              value: state.selectedPeriod,
              onChanged: (value) {
                if (value != null) {
                  cubit.changePeriod(value);
                  Navigator.pop(context);
                }
              },
              items: const [
                DropdownMenuItem(value: 'day', child: Text('День')),
                DropdownMenuItem(value: 'week', child: Text('Неделя')),
                DropdownMenuItem(value: 'month', child: Text('Месяц')),
                DropdownMenuItem(value: 'all', child: Text('Все время')),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Тип напитка:'),
            DropdownButton<String>(
              value: state.selectedDrinkType,
              onChanged: (value) {
                if (value != null) {
                  cubit.changeDrinkType(value);
                  Navigator.pop(context);
                }
              },
              items: const [
                DropdownMenuItem(value: 'all', child: Text('Все напитки')),
                DropdownMenuItem(value: 'water', child: Text('Вода')),
                DropdownMenuItem(value: 'tea', child: Text('Чай')),
                DropdownMenuItem(value: 'coffee', child: Text('Кофе')),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );
  }
}