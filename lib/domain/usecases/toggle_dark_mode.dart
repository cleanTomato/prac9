import 'package:prac9/domain/repositories/settings_repository.dart';

class ToggleDarkMode {
  final SettingsRepository repository;

  ToggleDarkMode(this.repository);

  Future<void> call() {
    return repository.toggleDarkMode();
  }
}

