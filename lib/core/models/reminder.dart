class Reminder {
  final String id;
  final String title;
  final int hour;
  final int minute;
  final bool isActive;
  final List<int> repeatDays; // 1 = Пн, 7 = Вс

  const Reminder({
    required this.id,
    required this.title,
    required this.hour,
    required this.minute,
    required this.isActive,
    required this.repeatDays,
  });

  Reminder copyWith({
    String? id,
    String? title,
    int? hour,
    int? minute,
    bool? isActive,
    List<int>? repeatDays,
  }) {
    return Reminder(
      id: id ?? this.id,
      title: title ?? this.title,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      isActive: isActive ?? this.isActive,
      repeatDays: repeatDays ?? this.repeatDays,
    );
  }
}

