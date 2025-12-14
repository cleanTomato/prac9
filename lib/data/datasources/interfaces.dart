import 'package:prac9/data/dtos/settings_dto.dart';
import 'package:prac9/data/dtos/user_dto.dart';
import 'package:prac9/data/dtos/reminder_dto.dart';
import 'package:prac9/data/dtos/water_intake_dto.dart';

/// Интерфейс для работы с настройками
abstract class SettingsLocalDataSource {
  Future<SettingsDto> getSettings();
  Future<void> saveSettings(SettingsDto settings);
}

/// Интерфейс для работы с аутентификацией
abstract class AuthLocalDataSource {
  Future<void> saveUser(UserDto user);
  Future<UserDto?> getCurrentUser();
  Future<void> clearUser();
  Future<bool> isAuthenticated();
}

/// Интерфейс для работы с напоминаниями
abstract class RemindersLocalDataSource {
  Future<List<ReminderDto>> getReminders();
  Future<void> saveReminder(ReminderDto reminder);
  Future<void> deleteReminder(String id);
  Future<void> clearAll();
}

/// Интерфейс для работы с водным балансом
abstract class WaterLocalDataSource {
  Future<List<WaterIntakeDto>> getIntakes();
  Future<void> saveIntake(WaterIntakeDto intake);
  Future<void> deleteIntake(String id);
  Future<void> clearAll();
}