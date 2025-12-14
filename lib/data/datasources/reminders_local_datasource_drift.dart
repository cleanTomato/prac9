import 'package:prac9/data/database/app_database.dart';
import 'package:prac9/data/dtos/reminder_dto.dart';
import 'package:prac9/data/datasources/interfaces.dart';

class RemindersLocalDataSourceDrift implements RemindersLocalDataSource {
  final AppDatabase _database;

  RemindersLocalDataSourceDrift(this._database);

  @override
  Future<List<ReminderDto>> getReminders() async {
    try {
      final reminders = await _database.getAllReminders();
      return reminders.map((e) => ReminderDto(
        id: e.id,
        title: e.title,
        hour: e.hour,
        minute: e.minute,
        isActive: e.isActive,
        repeatDays: e.repeatDays,
      )).toList();
    } catch (e) {
      print('Ошибка при получении напоминаний: $e');
      return [];
    }
  }

  @override
  Future<void> saveReminder(ReminderDto reminder) async {
    try {
      final item = Reminder(
        id: reminder.id,
        title: reminder.title,
        hour: reminder.hour,
        minute: reminder.minute,
        isActive: reminder.isActive,
        repeatDays: reminder.repeatDays,
      );

      final existing = await _database.getReminderById(reminder.id);
      if (existing != null) {
        await _database.updateReminder(item);
      } else {
        await _database.insertReminder(item);
      }
    } catch (e) {
      print('Ошибка при сохранении напоминания: $e');
      throw Exception('Не удалось сохранить напоминание: $e');
    }
  }

  @override
  Future<void> deleteReminder(String id) async {
    try {
      final result = await _database.deleteReminder(id);
      print('Удалено напоминаний: $result');
    } catch (e) {
      print('Ошибка при удалении напоминания: $e');
      throw Exception('Не удалось удалить напоминание: $e');
    }
  }

  @override
  Future<void> clearAll() async {
    try {
      await _database.clearAllReminders();
      print('Все напоминания очищены');
    } catch (e) {
      print('Ошибка при очистке напоминаний: $e');
      throw Exception('Не удалось очистить напоминания: $e');
    }
  }

  Future<List<ReminderDto>> getActiveReminders() async {
    try {
      final reminders = await _database.getActiveReminders();
      return reminders.map((e) => ReminderDto(
        id: e.id,
        title: e.title,
        hour: e.hour,
        minute: e.minute,
        isActive: e.isActive,
        repeatDays: e.repeatDays,
      )).toList();
    } catch (e) {
      print('Ошибка при получении активных напоминаний: $e');
      return [];
    }
  }

  Future<void> toggleReminder(String id, bool isActive) async {
    try {
      final reminder = await _database.getReminderById(id);
      if (reminder != null) {
        final updated = Reminder(
          id: reminder.id,
          title: reminder.title,
          hour: reminder.hour,
          minute: reminder.minute,
          isActive: isActive,
          repeatDays: reminder.repeatDays,
        );
        await _database.updateReminder(updated);
      }
    } catch (e) {
      print('Ошибка при переключении напоминания: $e');
      throw Exception('Не удалось обновить напоминание: $e');
    }
  }
}