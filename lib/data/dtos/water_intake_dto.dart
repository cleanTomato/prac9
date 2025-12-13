/// Data Transfer Object для информации о потреблении воды
class WaterIntakeDto {
  final String id;
  final int volume;
  final String drinkType;
  final String time;

  const WaterIntakeDto({
    required this.id,
    required this.volume,
    required this.drinkType,
    required this.time,
  });

  /// Создать DTO из JSON
  factory WaterIntakeDto.fromJson(Map<String, dynamic> json) {
    return WaterIntakeDto(
      id: json['id'] as String,
      volume: json['volume'] as int,
      drinkType: json['drinkType'] as String,
      time: json['time'] as String,
    );
  }

  /// Преобразовать DTO в JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'volume': volume,
      'drinkType': drinkType,
      'time': time,
    };
  }
}

