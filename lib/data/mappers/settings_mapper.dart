import 'package:prac9/core/models/settings.dart';
import 'package:prac9/data/dtos/settings_dto.dart';

/// Маппер для преобразования между Settings и SettingsDto
class SettingsMapper {
  /// Преобразовать модель в DTO
  static SettingsDto toDto(Settings model) {
    return SettingsDto(
      dailyGoal: model.dailyGoal,
      isDarkMode: model.isDarkMode,
    );
  }

  /// Преобразовать DTO в модель
  static Settings fromDto(SettingsDto dto) {
    return Settings(
      dailyGoal: dto.dailyGoal,
      isDarkMode: dto.isDarkMode,
    );
  }
}

