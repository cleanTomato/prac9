/// Data Transfer Object для настроек
class SettingsDto {
  final int dailyGoal;
  final bool isDarkMode;

  const SettingsDto({
    required this.dailyGoal,
    required this.isDarkMode,
  });


  /// Создать DTO из JSON
  factory SettingsDto.fromJson(Map<String, dynamic> json) {
    return SettingsDto(
      dailyGoal: json['dailyGoal'] as int,
      isDarkMode: json['isDarkMode'] as bool,
    );
  }

  /// Преобразовать DTO в JSON
  Map<String, dynamic> toJson() {
    return {
      'dailyGoal': dailyGoal,
      'isDarkMode': isDarkMode,
    };
  }
}

