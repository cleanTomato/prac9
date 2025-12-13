import 'package:prac9/core/models/reminder.dart';
import 'package:prac9/domain/repositories/reminders_repository.dart';

class AddReminder {
  final RemindersRepository repository;

  AddReminder(this.repository);

  Future<void> call(Reminder reminder) {
    return repository.addReminder(reminder);
  }
}

