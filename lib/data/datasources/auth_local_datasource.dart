import 'package:prac9/data/dtos/user_dto.dart';

/// Локальный источник данных для работы с аутентификацией
abstract class AuthLocalDataSource {
  /// Сохранить текущего пользователя
  Future<void> saveUser(UserDto user);

  /// Получить текущего пользователя
  Future<UserDto?> getCurrentUser();

  /// Удалить текущего пользователя
  Future<void> clearUser();

  /// Проверить, авторизован ли пользователь
  Future<bool> isAuthenticated();
}

/// Реализация локального источника данных (in-memory)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  UserDto? _currentUser;

  @override
  Future<void> saveUser(UserDto user) async {
    _currentUser = user;
  }

  @override
  Future<UserDto?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<void> clearUser() async {
    _currentUser = null;
  }

  @override
  Future<bool> isAuthenticated() async {
    return _currentUser != null;
  }
}

