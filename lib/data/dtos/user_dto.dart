/// Data Transfer Object для пользователя
class UserDto {
  final String id;
  final String email;
  final String name;

  const UserDto({
    required this.id,
    required this.email,
    required this.name,
  });

  /// Создать DTO из JSON
  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
    );
  }

  /// Преобразовать DTO в JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
    };
  }
}

