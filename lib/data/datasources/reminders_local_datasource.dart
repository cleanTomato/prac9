import 'package:prac9/data/dtos/reminder_dto.dart';

/// Локальный источник данных для работы с напоминаниями
abstract class RemindersLocalDataSource {
  /// Получить все напоминания
  Future<List<ReminderDto>> getReminders();

  /// Сохранить напоминание
  Future<void> saveReminder(ReminderDto reminder);

  /// Удалить напоминание
  Future<void> deleteReminder(String id);

  /// Очистить все напоминания
  Future<void> clearAll();
}

/// Реализация локального источника данных (in-memory)
class RemindersLocalDataSourceImpl implements RemindersLocalDataSource {
  final List<ReminderDto> _reminders = [];

  @override
  Future<List<ReminderDto>> getReminders() async {
    return List.unmodifiable(_reminders);
  }

  @override
  Future<void> saveReminder(ReminderDto reminder) async {
    final index = _reminders.indexWhere((r) => r.id == reminder.id);
    if (index >= 0) {
      _reminders[index] = reminder;
    } else {
      _reminders.add(reminder);
    }
  }

  @override
  Future<void> deleteReminder(String id) async {
    _reminders.removeWhere((reminder) => reminder.id == id);
  }

  @override
  Future<void> clearAll() async {
    _reminders.clear();
  }
}

