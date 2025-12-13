import 'package:flutter_bloc/flutter_bloc.dart';

abstract class ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final String name;
  final String email;
  final int weight;
  final int height;

  ProfileLoaded({
    required this.name,
    required this.email,
    required this.weight,
    required this.height,
  });

  ProfileLoaded copyWith({
    String? name,
    String? email,
    int? weight,
    int? height,
  }) {
    return ProfileLoaded(
      name: name ?? this.name,
      email: email ?? this.email,
      weight: weight ?? this.weight,
      height: height ?? this.height,
    );
  }
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileLoading()) {
    _loadProfile();
  }

  void _loadProfile() {
    // TODO: Загрузка из хранилища
    final profile = ProfileLoaded(
      name: 'Иван Иванов',
      email: 'ivan@example.com',
      weight: 75,
      height: 180,
    );

    emit(profile);
  }

  void updateName(String name) {
    if (state is ProfileLoaded) {
      final current = state as ProfileLoaded;
      emit(current.copyWith(name: name));
    }
  }

  void updateEmail(String email) {
    if (state is ProfileLoaded) {
      final current = state as ProfileLoaded;
      emit(current.copyWith(email: email));
    }
  }

  void updateWeight(int weight) {
    if (state is ProfileLoaded) {
      final current = state as ProfileLoaded;
      emit(current.copyWith(weight: weight));
    }
  }

  void updateHeight(int height) {
    if (state is ProfileLoaded) {
      final current = state as ProfileLoaded;
      emit(current.copyWith(height: height));
    }
  }
}

