import 'package:prac9/core/models/settings.dart';
import 'package:prac9/domain/repositories/settings_repository.dart';

class GetSettings {
  final SettingsRepository repository;

  GetSettings(this.repository);

  Future<Settings> call() {
    return repository.getSettings();
  }
}

