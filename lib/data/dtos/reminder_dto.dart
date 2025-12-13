/// Data Transfer Object для напоминаний
class ReminderDto {
  final String id;
  final String title;
  final int hour;
  final int minute;
  final bool isActive;
  final List<int> repeatDays;

  const ReminderDto({
    required this.id,
    required this.title,
    required this.hour,
    required this.minute,
    required this.isActive,
    required this.repeatDays,
  });

  /// Создать DTO из JSON
  factory ReminderDto.fromJson(Map<String, dynamic> json) {
    return ReminderDto(
      id: json['id'] as String,
      title: json['title'] as String,
      hour: json['hour'] as int,
      minute: json['minute'] as int,
      isActive: json['isActive'] as bool,
      repeatDays: List<int>.from(json['repeatDays'] as List),
    );
  }

  /// Преобразовать DTO в JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'hour': hour,
      'minute': minute,
      'isActive': isActive,
      'repeatDays': repeatDays,
    };
  }
}

