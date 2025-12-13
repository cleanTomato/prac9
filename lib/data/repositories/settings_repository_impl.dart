import 'package:flutter/foundation.dart';
import 'package:prac9/core/models/settings.dart';
import 'package:prac9/data/datasources/settings_local_datasource.dart';
import 'package:prac9/data/mappers/settings_mapper.dart';
import 'package:prac9/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl extends ChangeNotifier implements SettingsRepository {
  final SettingsLocalDataSource dataSource;
  Settings? _cachedSettings;

  SettingsRepositoryImpl(this.dataSource);

  @override
  Future<Settings> getSettings() async {
    if (_cachedSettings == null) {
      final dto = await dataSource.getSettings();
      _cachedSettings = SettingsMapper.fromDto(dto);
    }
    return _cachedSettings!;
  }

  @override
  Future<void> updateDailyGoal(int goal) async {
    final current = await getSettings();
    final updated = current.copyWith(dailyGoal: goal);
    final dto = SettingsMapper.toDto(updated);
    await dataSource.saveSettings(dto);
    _cachedSettings = updated;
    notifyListeners();
  }

  @override
  Future<void> toggleDarkMode() async {
    final current = await getSettings();
    final updated = current.copyWith(isDarkMode: !current.isDarkMode);
    final dto = SettingsMapper.toDto(updated);
    await dataSource.saveSettings(dto);
    _cachedSettings = updated;
    notifyListeners();
  }

  @override
  Future<void> resetToDefault() async {
    const defaultSettings = Settings(
      dailyGoal: 2000,
      isDarkMode: false,
    );
    final dto = SettingsMapper.toDto(defaultSettings);
    await dataSource.saveSettings(dto);
    _cachedSettings = defaultSettings;
    notifyListeners();
  }

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
  }
}

