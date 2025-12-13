import 'package:get_it/get_it.dart';
import 'package:prac9/core/services/ui_logic_service.dart';

// Data Sources
import 'package:prac9/data/datasources/water_local_datasource.dart';
import 'package:prac9/data/datasources/settings_local_datasource.dart';
import 'package:prac9/data/datasources/reminders_local_datasource.dart';
import 'package:prac9/data/datasources/auth_local_datasource.dart';

// Repositories
import 'package:prac9/domain/repositories/water_repository.dart';
import 'package:prac9/data/repositories/water_repository_impl.dart';
import 'package:prac9/domain/repositories/settings_repository.dart';
import 'package:prac9/data/repositories/settings_repository_impl.dart';
import 'package:prac9/domain/repositories/reminders_repository.dart';
import 'package:prac9/data/repositories/reminders_repository_impl.dart';
import 'package:prac9/domain/repositories/auth_repository.dart';
import 'package:prac9/data/repositories/auth_repository_impl.dart';

// Use Cases
import 'package:prac9/domain/usecases/add_water_intake.dart';
import 'package:prac9/domain/usecases/delete_water_intake.dart';
import 'package:prac9/domain/usecases/get_water_intakes.dart';
import 'package:prac9/domain/usecases/get_total_intake.dart';
import 'package:prac9/domain/usecases/get_water_progress.dart';
import 'package:prac9/domain/usecases/get_settings.dart';
import 'package:prac9/domain/usecases/update_daily_goal.dart';
import 'package:prac9/domain/usecases/toggle_dark_mode.dart';
import 'package:prac9/domain/usecases/reset_settings.dart';
import 'package:prac9/domain/usecases/get_reminders.dart';
import 'package:prac9/domain/usecases/add_reminder.dart';
import 'package:prac9/domain/usecases/update_reminder.dart';
import 'package:prac9/domain/usecases/delete_reminder.dart';
import 'package:prac9/domain/usecases/toggle_reminder.dart';
import 'package:prac9/domain/usecases/login.dart';
import 'package:prac9/domain/usecases/register.dart';
import 'package:prac9/domain/usecases/logout.dart';
import 'package:prac9/domain/usecases/get_current_user.dart';

final GetIt serviceLocator = GetIt.instance;

void setupServiceLocator() {
  // Services
  serviceLocator.registerLazySingleton<UILogicService>(() => UILogicService());

  // Data Sources
  serviceLocator.registerLazySingleton<WaterLocalDataSource>(
    () => WaterLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<SettingsLocalDataSource>(
    () => SettingsLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<RemindersLocalDataSource>(
    () => RemindersLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(),
  );

  // Repositories
  serviceLocator.registerLazySingleton<WaterRepository>(
    () => WaterRepositoryImpl(serviceLocator<WaterLocalDataSource>()),
  );
  serviceLocator.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(serviceLocator<SettingsLocalDataSource>()),
  );
  serviceLocator.registerLazySingleton<RemindersRepository>(
    () => RemindersRepositoryImpl(serviceLocator<RemindersLocalDataSource>()),
  );
  serviceLocator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(serviceLocator<AuthLocalDataSource>()),
  );

  // Use Cases - Water Tracker
  serviceLocator.registerLazySingleton<AddWaterIntake>(
    () => AddWaterIntake(serviceLocator<WaterRepository>()),
  );
  serviceLocator.registerLazySingleton<DeleteWaterIntake>(
    () => DeleteWaterIntake(serviceLocator<WaterRepository>()),
  );
  serviceLocator.registerLazySingleton<GetWaterIntakes>(
    () => GetWaterIntakes(serviceLocator<WaterRepository>()),
  );
  serviceLocator.registerLazySingleton<GetTotalIntake>(
    () => GetTotalIntake(serviceLocator<WaterRepository>()),
  );
  serviceLocator.registerLazySingleton<GetWaterProgress>(
    () => GetWaterProgress(serviceLocator<WaterRepository>()),
  );

  // Use Cases - Settings
  serviceLocator.registerLazySingleton<GetSettings>(
    () => GetSettings(serviceLocator<SettingsRepository>()),
  );
  serviceLocator.registerLazySingleton<UpdateDailyGoal>(
    () => UpdateDailyGoal(serviceLocator<SettingsRepository>()),
  );
  serviceLocator.registerLazySingleton<ToggleDarkMode>(
    () => ToggleDarkMode(serviceLocator<SettingsRepository>()),
  );
  serviceLocator.registerLazySingleton<ResetSettings>(
    () => ResetSettings(serviceLocator<SettingsRepository>()),
  );

  // Use Cases - Reminders
  serviceLocator.registerLazySingleton<GetReminders>(
    () => GetReminders(serviceLocator<RemindersRepository>()),
  );
  serviceLocator.registerLazySingleton<AddReminder>(
    () => AddReminder(serviceLocator<RemindersRepository>()),
  );
  serviceLocator.registerLazySingleton<UpdateReminder>(
    () => UpdateReminder(serviceLocator<RemindersRepository>()),
  );
  serviceLocator.registerLazySingleton<DeleteReminder>(
    () => DeleteReminder(serviceLocator<RemindersRepository>()),
  );
  serviceLocator.registerLazySingleton<ToggleReminder>(
    () => ToggleReminder(serviceLocator<RemindersRepository>()),
  );

  // Use Cases - Auth
  serviceLocator.registerLazySingleton<Login>(
    () => Login(serviceLocator<AuthRepository>()),
  );
  serviceLocator.registerLazySingleton<Register>(
    () => Register(serviceLocator<AuthRepository>()),
  );
  serviceLocator.registerLazySingleton<Logout>(
    () => Logout(serviceLocator<AuthRepository>()),
  );
  serviceLocator.registerLazySingleton<GetCurrentUser>(
    () => GetCurrentUser(serviceLocator<AuthRepository>()),
  );
}