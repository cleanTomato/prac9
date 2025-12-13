import 'package:prac9/core/models/reminder.dart';
import 'package:prac9/domain/repositories/reminders_repository.dart';

class GetReminders {
  final RemindersRepository repository;

  GetReminders(this.repository);

  Future<List<Reminder>> call() {
    return repository.getReminders();
  }
}

