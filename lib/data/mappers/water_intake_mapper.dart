import 'package:prac9/core/models/water_intake.dart';
import 'package:prac9/data/dtos/water_intake_dto.dart';

/// Маппер для преобразования между WaterIntake и WaterIntakeDto
class WaterIntakeMapper {
  /// Преобразовать модель в DTO
  static WaterIntakeDto toDto(WaterIntake model) {
    return WaterIntakeDto(
      id: model.id,
      volume: model.volume,
      drinkType: model.drinkType,
      time: model.time.toIso8601String(),
    );
  }

  /// Преобразовать DTO в модель
  static WaterIntake fromDto(WaterIntakeDto dto) {
    return WaterIntake(
      id: dto.id,
      volume: dto.volume,
      drinkType: dto.drinkType,
      time: DateTime.parse(dto.time),
    );
  }

  /// Преобразовать список моделей в список DTO
  static List<WaterIntakeDto> toDtoList(List<WaterIntake> models) {
    return models.map((model) => toDto(model)).toList();
  }

  /// Преобразовать список DTO в список моделей
  static List<WaterIntake> fromDtoList(List<WaterIntakeDto> dtos) {
    return dtos.map((dto) => fromDto(dto)).toList();
  }
}

