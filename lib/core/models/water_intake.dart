class WaterIntake {
  final String id;
  final int volume;
  final String drinkType;
  final DateTime time;

  const WaterIntake({
    required this.id,
    required this.volume,
    required this.drinkType,
    required this.time,
  });

  /// Рассчитывает эффективный объем с учетом коэффициента напитка
  int calculateEffectiveVolume(double coefficient) {
    return (volume * coefficient).round();
  }

  WaterIntake copyWith({
    String? id,
    int? volume,
    String? drinkType,
    DateTime? time,
  }) {
    return WaterIntake(
      id: id ?? this.id,
      volume: volume ?? this.volume,
      drinkType: drinkType ?? this.drinkType,
      time: time ?? this.time,
    );
  }
}

