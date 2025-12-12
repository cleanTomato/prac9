import 'package:flutter_bloc/flutter_bloc.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    // TODO: Реальная логика авторизации
    await Future.delayed(const Duration(seconds: 1));

    if (email.isNotEmpty && password.isNotEmpty) {
      emit(AuthSuccess());
    } else {
      emit(AuthError('Неверный email или пароль'));
    }
  }

  Future<void> register(String email, String password, String name) async {
    emit(AuthLoading());

    // TODO: Реальная логика регистрации
    await Future.delayed(const Duration(seconds: 1));

    if (email.isNotEmpty && password.isNotEmpty && name.isNotEmpty) {
      emit(AuthSuccess());
    } else {
      emit(AuthError('Заполните все поля'));
    }
  }

  void logout() {
    emit(AuthInitial());
  }
}