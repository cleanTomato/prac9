import 'package:prac9/domain/repositories/settings_repository.dart';

class ResetSettings {
  final SettingsRepository repository;

  ResetSettings(this.repository);

  Future<void> call() {
    return repository.resetToDefault();
  }
}

