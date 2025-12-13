/// Базовый класс для исключений приложения
abstract class AppException implements Exception {
  final String message;
  const AppException(this.message);
}

/// Ошибка аутентификации
class AuthException extends AppException {
  const AuthException(super.message);
}

/// Ошибка работы с данными
class DataException extends AppException {
  const DataException(super.message);
}

/// Ошибка сети
class NetworkException extends AppException {
  const NetworkException(super.message);
}

