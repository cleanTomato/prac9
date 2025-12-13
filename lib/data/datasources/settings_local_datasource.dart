import 'package:prac9/data/dtos/settings_dto.dart';

/// Локальный источник данных для работы с настройками
abstract class SettingsLocalDataSource {
  /// Получить настройки
  Future<SettingsDto> getSettings();

  /// Сохранить настройки
  Future<void> saveSettings(SettingsDto settings);
}

/// Реализация локального источника данных (in-memory)
class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  SettingsDto _settings = const SettingsDto(
    dailyGoal: 2000,
    isDarkMode: false,
  );

  @override
  Future<SettingsDto> getSettings() async {
    return _settings;
  }

  @override
  Future<void> saveSettings(SettingsDto settings) async {
    _settings = settings;
  }
}

