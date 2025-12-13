import 'package:prac9/core/models/user.dart';
import 'package:prac9/data/datasources/auth_local_datasource.dart';
import 'package:prac9/data/mappers/user_mapper.dart';
import 'package:prac9/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource dataSource;

  AuthRepositoryImpl(this.dataSource);

  @override
  Future<User> login(String email, String password) async {
    // TODO: Реальная логика авторизации
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.isEmpty) {
      throw Exception('Неверный email или пароль');
    }

    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: email.split('@').first,
    );

    final dto = UserMapper.toDto(user);
    await dataSource.saveUser(dto);
    return user;
  }

  @override
  Future<User> register(String email, String password, String name) async {
    // TODO: Реальная логика регистрации
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.isEmpty || name.isEmpty) {
      throw Exception('Заполните все поля');
    }

    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: name,
    );

    final dto = UserMapper.toDto(user);
    await dataSource.saveUser(dto);
    return user;
  }

  @override
  Future<void> logout() async {
    await dataSource.clearUser();
  }

  @override
  Future<User?> getCurrentUser() async {
    final dto = await dataSource.getCurrentUser();
    return dto != null ? UserMapper.fromDto(dto) : null;
  }

  @override
  Future<bool> isAuthenticated() async {
    return await dataSource.isAuthenticated();
  }
}

