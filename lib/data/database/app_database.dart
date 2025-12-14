import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

// Импортируем сгенерированную часть
part 'app_database.g.dart';

// Таблица для записей о потреблении воды
class WaterIntakes extends Table {
  TextColumn get id => text()();
  IntColumn get volume => integer()();
  TextColumn get drinkType => text()();
  DateTimeColumn get time => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// Таблица для напоминаний
class Reminders extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  IntColumn get hour => integer()();
  IntColumn get minute => integer()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get repeatDays => text().map(const RepeatDaysConverter())();

  @override
  Set<Column> get primaryKey => {id};
}

// Конвертер для преобразования List<int> в строку и обратно
class RepeatDaysConverter extends TypeConverter<List<int>, String> {
  const RepeatDaysConverter();

  @override
  List<int> fromSql(String fromDb) {
    if (fromDb.isEmpty) return [];
    return fromDb.split(',').map((e) => int.parse(e.trim())).toList();
  }

  @override
  String toSql(List<int> value) {
    return value.join(',');
  }
}

@DriftDatabase(
  tables: [WaterIntakes, Reminders],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      // Для будущих миграций
    },
  );

  // Методы для работы с записями о воде
  Future<List<WaterIntake>> getAllWaterIntakes() => select(waterIntakes).get();

  Future<int> insertWaterIntake(WaterIntake item) =>
      into(waterIntakes).insert(item, mode: InsertMode.insertOrReplace);

  Future<bool> updateWaterIntake(WaterIntake item) => update(waterIntakes).replace(item);

  Future<int> deleteWaterIntake(String id) =>
      (delete(waterIntakes)..where((t) => t.id.equals(id))).go();

  Future<WaterIntake?> getWaterIntakeById(String id) =>
      (select(waterIntakes)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<WaterIntake>> getWaterIntakesByDate(DateTime date) {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));

    return (select(waterIntakes)
      ..where((t) => t.time.isBetweenValues(start, end)))
        .get();
  }

  Future<void> clearAllWaterIntakes() => delete(waterIntakes).go();

  // Методы для работы с напоминаниями
  Future<List<Reminder>> getAllReminders() => select(reminders).get();

  Future<int> insertReminder(Reminder item) =>
      into(reminders).insert(item, mode: InsertMode.insertOrReplace);

  Future<bool> updateReminder(Reminder item) => update(reminders).replace(item);

  Future<int> deleteReminder(String id) =>
      (delete(reminders)..where((t) => t.id.equals(id))).go();

  Future<Reminder?> getReminderById(String id) =>
      (select(reminders)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<Reminder>> getActiveReminders() =>
      (select(reminders)..where((t) => t.isActive.equals(true))).get();

  Future<void> clearAllReminders() => delete(reminders).go();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'water_tracker.db'));
    return NativeDatabase(file);
  });
}