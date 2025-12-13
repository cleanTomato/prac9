import 'package:prac9/core/models/user.dart';
import 'package:prac9/data/dtos/user_dto.dart';

/// Маппер для преобразования между User и UserDto
class UserMapper {
  /// Преобразовать модель в DTO
  static UserDto toDto(User model) {
    return UserDto(
      id: model.id,
      email: model.email,
      name: model.name,
    );
  }

  /// Преобразовать DTO в модель
  static User fromDto(UserDto dto) {
    return User(
      id: dto.id,
      email: dto.email,
      name: dto.name,
    );
  }
}

