import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:prac9/data/dtos/user_dto.dart';
import 'dart:convert';
import 'package:prac9/data/datasources/interfaces.dart';

class AuthLocalDataSourceSecureStorage implements AuthLocalDataSource {
  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    ),
  );

  static const String _keyUser = 'current_user';
  static const String _keyAuthToken = 'auth_token';

  @override
  Future<void> saveUser(UserDto user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      await _storage.write(key: _keyUser, value: userJson);

      final mockToken = _generateMockToken(user);
      await _storage.write(key: _keyAuthToken, value: mockToken);

      print('Пользователь сохранен: ${user.email}, токен: $mockToken');
    } catch (e) {
      print('Ошибка при сохранении пользователя: $e');
      throw Exception('Не удалось сохранить данные пользователя');
    }
  }

  @override
  Future<UserDto?> getCurrentUser() async {
    try {
      final userJson = await _storage.read(key: _keyUser);
      if (userJson != null) {
        final Map<String, dynamic> json = jsonDecode(userJson);
        return UserDto.fromJson(json);
      }
      return null;
    } catch (e) {
      print('Ошибка при получении пользователя: $e');
      return null;
    }
  }

  @override
  Future<void> clearUser() async {
    try {
      await Future.wait([
        _storage.delete(key: _keyUser),
        _storage.delete(key: _keyAuthToken),
      ]);
      print('Данные пользователя удалены');
    } catch (e) {
      print('Ошибка при удалении пользователя: $e');
      throw Exception('Не удалось выйти из системы');
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    try {
      final token = await _storage.read(key: _keyAuthToken);
      final user = await getCurrentUser();
      return token != null && user != null;
    } catch (e) {
      print('Ошибка при проверке аутентификации: $e');
      return false;
    }
  }

  Future<String?> getAuthToken() async {
    try {
      return await _storage.read(key: _keyAuthToken);
    } catch (e) {
      print('Ошибка при получении токена: $e');
      return null;
    }
  }

  Future<void> saveAuthToken(String token) async {
    try {
      await _storage.write(key: _keyAuthToken, value: token);
      print('Токен аутентификации сохранен');
    } catch (e) {
      print('Ошибка при сохранении токена: $e');
      rethrow;
    }
  }

  String _generateMockToken(UserDto user) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final data = '${user.id}_${user.email}_$timestamp';
    return base64Encode(utf8.encode(data));
  }
}