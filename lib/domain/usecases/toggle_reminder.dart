import 'package:prac9/domain/repositories/reminders_repository.dart';

class ToggleReminder {
  final RemindersRepository repository;

  ToggleReminder(this.repository);

  Future<void> call(String id) {
    return repository.toggleReminder(id);
  }
}

