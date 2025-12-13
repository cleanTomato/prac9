import 'package:prac9/core/models/reminder.dart';
import 'package:prac9/data/dtos/reminder_dto.dart';

/// Маппер для преобразования между Reminder и ReminderDto
class ReminderMapper {
  /// Преобразовать модель в DTO
  static ReminderDto toDto(Reminder model) {
    return ReminderDto(
      id: model.id,
      title: model.title,
      hour: model.hour,
      minute: model.minute,
      isActive: model.isActive,
      repeatDays: model.repeatDays,
    );
  }

  /// Преобразовать DTO в модель
  static Reminder fromDto(ReminderDto dto) {
    return Reminder(
      id: dto.id,
      title: dto.title,
      hour: dto.hour,
      minute: dto.minute,
      isActive: dto.isActive,
      repeatDays: dto.repeatDays,
    );
  }

  /// Преобразовать список моделей в список DTO
  static List<ReminderDto> toDtoList(List<Reminder> models) {
    return models.map((model) => toDto(model)).toList();
  }

  /// Преобразовать список DTO в список моделей
  static List<Reminder> fromDtoList(List<ReminderDto> dtos) {
    return dtos.map((dto) => fromDto(dto)).toList();
  }
}

