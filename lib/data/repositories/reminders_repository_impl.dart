import 'package:prac9/core/models/reminder.dart';
import 'package:prac9/data/datasources/reminders_local_datasource.dart';
import 'package:prac9/data/mappers/reminder_mapper.dart';
import 'package:prac9/domain/repositories/reminders_repository.dart';

class RemindersRepositoryImpl implements RemindersRepository {
  final RemindersLocalDataSource dataSource;

  RemindersRepositoryImpl(this.dataSource);

  @override
  Future<List<Reminder>> getReminders() async {
    final dtos = await dataSource.getReminders();
    return ReminderMapper.fromDtoList(dtos);
  }

  @override
  Future<void> addReminder(Reminder reminder) async {
    final dto = ReminderMapper.toDto(reminder);
    await dataSource.saveReminder(dto);
  }

  @override
  Future<void> updateReminder(Reminder reminder) async {
    final dto = ReminderMapper.toDto(reminder);
    await dataSource.saveReminder(dto);
  }

  @override
  Future<void> deleteReminder(String id) async {
    await dataSource.deleteReminder(id);
  }

  @override
  Future<void> toggleReminder(String id) async {
    final reminders = await getReminders();
    final reminder = reminders.firstWhere((r) => r.id == id);
    final updated = reminder.copyWith(isActive: !reminder.isActive);
    await updateReminder(updated);
  }
}

