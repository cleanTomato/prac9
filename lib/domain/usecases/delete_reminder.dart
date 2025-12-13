import 'package:prac9/domain/repositories/reminders_repository.dart';

class DeleteReminder {
  final RemindersRepository repository;

  DeleteReminder(this.repository);

  Future<void> call(String id) {
    return repository.deleteReminder(id);
  }
}

