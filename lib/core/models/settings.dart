class Settings {
  final int dailyGoal;
  final bool isDarkMode;

  const Settings({
    required this.dailyGoal,
    required this.isDarkMode,
  });

  Settings copyWith({
    int? dailyGoal,
    bool? isDarkMode,
  }) {
    return Settings(
      dailyGoal: dailyGoal ?? this.dailyGoal,
      isDarkMode: isDarkMode ?? this.isDarkMode,
    );
  }
}

