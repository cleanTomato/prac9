import 'package:flutter/material.dart';

class Reminder {
  final String id;
  final String title;
  final TimeOfDay time;
  final bool isActive;
  final List<int> repeatDays; // 1 = Пн, 7 = Вс

  Reminder({
    required this.id,
    required this.title,
    required this.time,
    required this.isActive,
    required this.repeatDays,
  });

  Reminder copyWith({
    String? id,
    String? title,
    TimeOfDay? time,
    bool? isActive,
    List<int>? repeatDays,
  }) {
    return Reminder(
      id: id ?? this.id,
      title: title ?? this.title,
      time: time ?? this.time,
      isActive: isActive ?? this.isActive,
      repeatDays: repeatDays ?? this.repeatDays,
    );
  }

  String getTimeFormatted(BuildContext context) {
    return time.format(context);
  }

  String getRepeatDaysText() {
    if (repeatDays.isEmpty) return 'Без повтора';

    // Проверяем, содержит ли список все дни недели (1-7)
    bool hasAllDays() {
      for (int i = 1; i <= 7; i++) {
        if (!repeatDays.contains(i)) return false;
      }
      return true;
    }

    // Проверяем, содержит ли список все будни (1-5)
    bool hasAllWeekdays() {
      for (int i = 1; i <= 5; i++) {
        if (!repeatDays.contains(i)) return false;
      }
      return true;
    }

    // Проверяем, содержит ли список выходные (6,7)
    bool hasAllWeekends() {
      return repeatDays.contains(6) && repeatDays.contains(7);
    }

    if (hasAllDays()) return 'Каждый день';
    if (hasAllWeekdays() && repeatDays.length == 5) return 'По будням';
    if (hasAllWeekends() && repeatDays.length == 2) return 'По выходным';

    final dayNames = {
      1: 'Пн',
      2: 'Вт',
      3: 'Ср',
      4: 'Чт',
      5: 'Пт',
      6: 'Сб',
      7: 'Вс',
    };

    // Сортируем дни недели и конвертируем в названия
    final sortedDays = List<int>.from(repeatDays)..sort();
    final dayStrings = sortedDays.map((day) => dayNames[day] ?? '').where((s) => s.isNotEmpty);

    return dayStrings.join(', ');
  }
}