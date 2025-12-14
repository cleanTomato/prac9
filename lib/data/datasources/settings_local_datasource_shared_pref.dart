import 'package:shared_preferences/shared_preferences.dart';
import 'package:prac9/data/dtos/settings_dto.dart';
import 'package:prac9/data/datasources/interfaces.dart';

class SettingsLocalDataSourceSharedPref implements SettingsLocalDataSource {
  static const String _keyDailyGoal = 'daily_goal';
  static const String _keyDarkMode = 'dark_mode';
  static const int _defaultDailyGoal = 2000;
  static const bool _defaultDarkMode = false;

  @override
  Future<SettingsDto> getSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final dailyGoal = prefs.getInt(_keyDailyGoal) ?? _defaultDailyGoal;
      final isDarkMode = prefs.getBool(_keyDarkMode) ?? _defaultDarkMode;

      print('Настройки загружены: цель=$dailyGoal, тема=$isDarkMode');

      return SettingsDto(
        dailyGoal: dailyGoal,
        isDarkMode: isDarkMode,
      );
    } catch (e) {
      print('Ошибка при загрузке настроек: $e');
      return const SettingsDto(
        dailyGoal: _defaultDailyGoal,
        isDarkMode: _defaultDarkMode,
      );
    }
  }

  @override
  Future<void> saveSettings(SettingsDto settings) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await Future.wait([
        prefs.setInt(_keyDailyGoal, settings.dailyGoal),
        prefs.setBool(_keyDarkMode, settings.isDarkMode),
      ]);

      print('Настройки сохранены: цель=${settings.dailyGoal}, тема=${settings.isDarkMode}');
    } catch (e) {
      print('Ошибка при сохранении настроек: $e');
      throw Exception('Не удалось сохранить настройки: $e');
    }
  }

  Future<void> saveDailyGoal(int goal) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_keyDailyGoal, goal);
      print('Дневная цель сохранена: $goal мл');
    } catch (e) {
      print('Ошибка при сохранении дневной цели: $e');
      rethrow;
    }
  }

  Future<void> saveDarkMode(bool isDarkMode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_keyDarkMode, isDarkMode);
      print('Режим темы сохранен: $isDarkMode');
    } catch (e) {
      print('Ошибка при сохранении темы: $e');
      rethrow;
    }
  }

  Future<void> clearAllSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_keyDailyGoal);
      await prefs.remove(_keyDarkMode);
      print('Все настройки очищены');
    } catch (e) {
      print('Ошибка при очистке настроек: $e');
      rethrow;
    }
  }
}