import 'package:prac9/core/models/reminder.dart';

/// Интерфейс репозитория для работы с напоминаниями
abstract class RemindersRepository {
  /// Получить все напоминания
  Future<List<Reminder>> getReminders();

  /// Добавить напоминание
  Future<void> addReminder(Reminder reminder);

  /// Обновить напоминание
  Future<void> updateReminder(Reminder reminder);

  /// Удалить напоминание
  Future<void> deleteReminder(String id);

  /// Переключить активность напоминания
  Future<void> toggleReminder(String id);
}

