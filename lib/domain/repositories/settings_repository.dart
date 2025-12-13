import 'package:prac9/core/models/settings.dart';

/// Интерфейс репозитория для работы с настройками
abstract class SettingsRepository {
  /// Получить текущие настройки
  Future<Settings> getSettings();

  /// Обновить дневную цель
  Future<void> updateDailyGoal(int goal);

  /// Переключить темную тему
  Future<void> toggleDarkMode();

  /// Сбросить настройки к значениям по умолчанию
  Future<void> resetToDefault();

  /// Подписаться на изменения настроек
  void addListener(VoidCallback listener);

  /// Отписаться от изменений настроек
  void removeListener(VoidCallback listener);
}

typedef VoidCallback = void Function();

