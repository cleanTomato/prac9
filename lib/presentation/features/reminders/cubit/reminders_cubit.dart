import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prac9/core/di/service_locator.dart';
import 'package:prac9/core/models/reminder.dart';
import 'package:prac9/domain/usecases/get_reminders.dart';
import 'package:prac9/domain/usecases/add_reminder.dart';
import 'package:prac9/domain/usecases/update_reminder.dart';
import 'package:prac9/domain/usecases/delete_reminder.dart';
import 'package:prac9/domain/usecases/toggle_reminder.dart';

abstract class RemindersState {}

class RemindersLoading extends RemindersState {}

class RemindersLoaded extends RemindersState {
  final List<Reminder> reminders;

  RemindersLoaded(this.reminders);
}

class RemindersCubit extends Cubit<RemindersState> {
  final GetReminders _getReminders = serviceLocator<GetReminders>();
  final AddReminder _addReminder = serviceLocator<AddReminder>();
  final UpdateReminder _updateReminder = serviceLocator<UpdateReminder>();
  final DeleteReminder _deleteReminder = serviceLocator<DeleteReminder>();
  final ToggleReminder _toggleReminder = serviceLocator<ToggleReminder>();

  RemindersCubit() : super(RemindersLoading()) {
    _loadReminders();
  }

  Future<void> _loadReminders() async {
    try {
      final reminders = await _getReminders();
      emit(RemindersLoaded(reminders));
    } catch (e) {
      // Handle error if needed
      emit(RemindersLoaded([]));
    }
  }

  Future<void> addReminder(Reminder reminder) async {
    try {
      await _addReminder(reminder);
      await _loadReminders();
    } catch (e) {
      // Handle error if needed
    }
  }

  Future<void> updateReminder(Reminder updatedReminder) async {
    try {
      await _updateReminder(updatedReminder);
      await _loadReminders();
    } catch (e) {
      // Handle error if needed
    }
  }

  Future<void> deleteReminder(String id) async {
    try {
      await _deleteReminder(id);
      await _loadReminders();
    } catch (e) {
      // Handle error if needed
    }
  }

  Future<void> toggleReminder(String id) async {
    try {
      await _toggleReminder(id);
      await _loadReminders();
    } catch (e) {
      // Handle error if needed
    }
  }
}

