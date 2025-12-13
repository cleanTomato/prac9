import 'package:prac9/core/models/user.dart';

/// Интерфейс репозитория для работы с аутентификацией
abstract class AuthRepository {
  /// Войти в систему
  Future<User> login(String email, String password);

  /// Зарегистрироваться
  Future<User> register(String email, String password, String name);

  /// Выйти из системы
  Future<void> logout();

  /// Получить текущего пользователя
  Future<User?> getCurrentUser();

  /// Проверить, авторизован ли пользователь
  Future<bool> isAuthenticated();
}

