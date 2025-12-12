import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prac9/features/reminders/domain/models/reminder.dart';

abstract class RemindersState {}

class RemindersLoading extends RemindersState {}

class RemindersLoaded extends RemindersState {
  final List<Reminder> reminders;

  RemindersLoaded(this.reminders);
}

class RemindersCubit extends Cubit<RemindersState> {
  RemindersCubit() : super(RemindersLoading()) {
    _loadReminders();
  }

  void _loadReminders() {
    // TODO: Загрузка из хранилища
    final reminders = [
      Reminder(
        id: '1',
        title: 'Утренний стакан воды',
        time: const TimeOfDay(hour: 8, minute: 0),
        isActive: true,
        repeatDays: [1, 2, 3, 4, 5, 6, 7],
      ),
      Reminder(
        id: '2',
        title: 'Перед обедом',
        time: const TimeOfDay(hour: 12, minute: 30),
        isActive: true,
        repeatDays: [1, 2, 3, 4, 5],
      ),
      Reminder(
        id: '3',
        title: 'Вечерний ритуал',
        time: const TimeOfDay(hour: 20, minute: 0),
        isActive: false,
        repeatDays: [1, 2, 3, 4, 5, 6, 7],
      ),
    ];
    emit(RemindersLoaded(reminders));
  }

  void addReminder(Reminder reminder) {
    if (state is RemindersLoaded) {
      final currentState = state as RemindersLoaded;
      final updatedReminders = List<Reminder>.from(currentState.reminders)
        ..add(reminder);
      emit(RemindersLoaded(updatedReminders));
      // TODO: Сохранить в хранилище
    }
  }

  void updateReminder(Reminder updatedReminder) {
    if (state is RemindersLoaded) {
      final currentState = state as RemindersLoaded;
      final updatedReminders = currentState.reminders.map((reminder) {
        if (reminder.id == updatedReminder.id) {
          return updatedReminder;
        }
        return reminder;
      }).toList();
      emit(RemindersLoaded(updatedReminders));
      // TODO: Сохранить в хранилище
    }
  }

  void deleteReminder(String id) {
    if (state is RemindersLoaded) {
      final currentState = state as RemindersLoaded;
      final updatedReminders = currentState.reminders
          .where((reminder) => reminder.id != id)
          .toList();
      emit(RemindersLoaded(updatedReminders));
      // TODO: Удалить из хранилища
    }
  }

  void toggleReminder(String id) {
    if (state is RemindersLoaded) {
      final currentState = state as RemindersLoaded;
      final updatedReminders = currentState.reminders.map((reminder) {
        if (reminder.id == id) {
          return reminder.copyWith(isActive: !reminder.isActive);
        }
        return reminder;
      }).toList();
      emit(RemindersLoaded(updatedReminders));
      // TODO: Сохранить в хранилища
    }
  }
}