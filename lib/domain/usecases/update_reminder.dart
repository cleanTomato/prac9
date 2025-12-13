import 'package:prac9/core/models/reminder.dart';
import 'package:prac9/domain/repositories/reminders_repository.dart';

class UpdateReminder {
  final RemindersRepository repository;

  UpdateReminder(this.repository);

  Future<void> call(Reminder reminder) {
    return repository.updateReminder(reminder);
  }
}

