// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $WaterIntakesTable extends WaterIntakes
    with TableInfo<$WaterIntakesTable, WaterIntake> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterIntakesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumeMeta = const VerificationMeta('volume');
  @override
  late final GeneratedColumn<int> volume = GeneratedColumn<int>(
    'volume',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _drinkTypeMeta = const VerificationMeta(
    'drinkType',
  );
  @override
  late final GeneratedColumn<String> drinkType = GeneratedColumn<String>(
    'drink_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<DateTime> time = GeneratedColumn<DateTime>(
    'time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, volume, drinkType, time];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_intakes';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterIntake> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('volume')) {
      context.handle(
        _volumeMeta,
        volume.isAcceptableOrUnknown(data['volume']!, _volumeMeta),
      );
    } else if (isInserting) {
      context.missing(_volumeMeta);
    }
    if (data.containsKey('drink_type')) {
      context.handle(
        _drinkTypeMeta,
        drinkType.isAcceptableOrUnknown(data['drink_type']!, _drinkTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_drinkTypeMeta);
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WaterIntake map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterIntake(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      volume: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}volume'],
      )!,
      drinkType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}drink_type'],
      )!,
      time: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}time'],
      )!,
    );
  }

  @override
  $WaterIntakesTable createAlias(String alias) {
    return $WaterIntakesTable(attachedDatabase, alias);
  }
}

class WaterIntake extends DataClass implements Insertable<WaterIntake> {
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['volume'] = Variable<int>(volume);
    map['drink_type'] = Variable<String>(drinkType);
    map['time'] = Variable<DateTime>(time);
    return map;
  }

  WaterIntakesCompanion toCompanion(bool nullToAbsent) {
    return WaterIntakesCompanion(
      id: Value(id),
      volume: Value(volume),
      drinkType: Value(drinkType),
      time: Value(time),
    );
  }

  factory WaterIntake.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterIntake(
      id: serializer.fromJson<String>(json['id']),
      volume: serializer.fromJson<int>(json['volume']),
      drinkType: serializer.fromJson<String>(json['drinkType']),
      time: serializer.fromJson<DateTime>(json['time']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'volume': serializer.toJson<int>(volume),
      'drinkType': serializer.toJson<String>(drinkType),
      'time': serializer.toJson<DateTime>(time),
    };
  }

  WaterIntake copyWith({
    String? id,
    int? volume,
    String? drinkType,
    DateTime? time,
  }) => WaterIntake(
    id: id ?? this.id,
    volume: volume ?? this.volume,
    drinkType: drinkType ?? this.drinkType,
    time: time ?? this.time,
  );
  WaterIntake copyWithCompanion(WaterIntakesCompanion data) {
    return WaterIntake(
      id: data.id.present ? data.id.value : this.id,
      volume: data.volume.present ? data.volume.value : this.volume,
      drinkType: data.drinkType.present ? data.drinkType.value : this.drinkType,
      time: data.time.present ? data.time.value : this.time,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterIntake(')
          ..write('id: $id, ')
          ..write('volume: $volume, ')
          ..write('drinkType: $drinkType, ')
          ..write('time: $time')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, volume, drinkType, time);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterIntake &&
          other.id == this.id &&
          other.volume == this.volume &&
          other.drinkType == this.drinkType &&
          other.time == this.time);
}

class WaterIntakesCompanion extends UpdateCompanion<WaterIntake> {
  final Value<String> id;
  final Value<int> volume;
  final Value<String> drinkType;
  final Value<DateTime> time;
  final Value<int> rowid;
  const WaterIntakesCompanion({
    this.id = const Value.absent(),
    this.volume = const Value.absent(),
    this.drinkType = const Value.absent(),
    this.time = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WaterIntakesCompanion.insert({
    required String id,
    required int volume,
    required String drinkType,
    required DateTime time,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       volume = Value(volume),
       drinkType = Value(drinkType),
       time = Value(time);
  static Insertable<WaterIntake> custom({
    Expression<String>? id,
    Expression<int>? volume,
    Expression<String>? drinkType,
    Expression<DateTime>? time,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (volume != null) 'volume': volume,
      if (drinkType != null) 'drink_type': drinkType,
      if (time != null) 'time': time,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WaterIntakesCompanion copyWith({
    Value<String>? id,
    Value<int>? volume,
    Value<String>? drinkType,
    Value<DateTime>? time,
    Value<int>? rowid,
  }) {
    return WaterIntakesCompanion(
      id: id ?? this.id,
      volume: volume ?? this.volume,
      drinkType: drinkType ?? this.drinkType,
      time: time ?? this.time,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (volume.present) {
      map['volume'] = Variable<int>(volume.value);
    }
    if (drinkType.present) {
      map['drink_type'] = Variable<String>(drinkType.value);
    }
    if (time.present) {
      map['time'] = Variable<DateTime>(time.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WaterIntakesCompanion(')
          ..write('id: $id, ')
          ..write('volume: $volume, ')
          ..write('drinkType: $drinkType, ')
          ..write('time: $time, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RemindersTable extends Reminders
    with TableInfo<$RemindersTable, Reminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  @override
  late final GeneratedColumn<int> hour = GeneratedColumn<int>(
    'hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minuteMeta = const VerificationMeta('minute');
  @override
  late final GeneratedColumn<int> minute = GeneratedColumn<int>(
    'minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<int>, String> repeatDays =
      GeneratedColumn<String>(
        'repeat_days',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<int>>($RemindersTable.$converterrepeatDays);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    hour,
    minute,
    isActive,
    repeatDays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<Reminder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('hour')) {
      context.handle(
        _hourMeta,
        hour.isAcceptableOrUnknown(data['hour']!, _hourMeta),
      );
    } else if (isInserting) {
      context.missing(_hourMeta);
    }
    if (data.containsKey('minute')) {
      context.handle(
        _minuteMeta,
        minute.isAcceptableOrUnknown(data['minute']!, _minuteMeta),
      );
    } else if (isInserting) {
      context.missing(_minuteMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Reminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reminder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      hour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour'],
      )!,
      minute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minute'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      repeatDays: $RemindersTable.$converterrepeatDays.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}repeat_days'],
        )!,
      ),
    );
  }

  @override
  $RemindersTable createAlias(String alias) {
    return $RemindersTable(attachedDatabase, alias);
  }

  static TypeConverter<List<int>, String> $converterrepeatDays =
      const RepeatDaysConverter();
}

class Reminder extends DataClass implements Insertable<Reminder> {
  final String id;
  final String title;
  final int hour;
  final int minute;
  final bool isActive;
  final List<int> repeatDays;
  const Reminder({
    required this.id,
    required this.title,
    required this.hour,
    required this.minute,
    required this.isActive,
    required this.repeatDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['hour'] = Variable<int>(hour);
    map['minute'] = Variable<int>(minute);
    map['is_active'] = Variable<bool>(isActive);
    {
      map['repeat_days'] = Variable<String>(
        $RemindersTable.$converterrepeatDays.toSql(repeatDays),
      );
    }
    return map;
  }

  RemindersCompanion toCompanion(bool nullToAbsent) {
    return RemindersCompanion(
      id: Value(id),
      title: Value(title),
      hour: Value(hour),
      minute: Value(minute),
      isActive: Value(isActive),
      repeatDays: Value(repeatDays),
    );
  }

  factory Reminder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reminder(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      hour: serializer.fromJson<int>(json['hour']),
      minute: serializer.fromJson<int>(json['minute']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      repeatDays: serializer.fromJson<List<int>>(json['repeatDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'hour': serializer.toJson<int>(hour),
      'minute': serializer.toJson<int>(minute),
      'isActive': serializer.toJson<bool>(isActive),
      'repeatDays': serializer.toJson<List<int>>(repeatDays),
    };
  }

  Reminder copyWith({
    String? id,
    String? title,
    int? hour,
    int? minute,
    bool? isActive,
    List<int>? repeatDays,
  }) => Reminder(
    id: id ?? this.id,
    title: title ?? this.title,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    isActive: isActive ?? this.isActive,
    repeatDays: repeatDays ?? this.repeatDays,
  );
  Reminder copyWithCompanion(RemindersCompanion data) {
    return Reminder(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      hour: data.hour.present ? data.hour.value : this.hour,
      minute: data.minute.present ? data.minute.value : this.minute,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      repeatDays: data.repeatDays.present
          ? data.repeatDays.value
          : this.repeatDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reminder(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('isActive: $isActive, ')
          ..write('repeatDays: $repeatDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, hour, minute, isActive, repeatDays);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reminder &&
          other.id == this.id &&
          other.title == this.title &&
          other.hour == this.hour &&
          other.minute == this.minute &&
          other.isActive == this.isActive &&
          other.repeatDays == this.repeatDays);
}

class RemindersCompanion extends UpdateCompanion<Reminder> {
  final Value<String> id;
  final Value<String> title;
  final Value<int> hour;
  final Value<int> minute;
  final Value<bool> isActive;
  final Value<List<int>> repeatDays;
  final Value<int> rowid;
  const RemindersCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.hour = const Value.absent(),
    this.minute = const Value.absent(),
    this.isActive = const Value.absent(),
    this.repeatDays = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RemindersCompanion.insert({
    required String id,
    required String title,
    required int hour,
    required int minute,
    this.isActive = const Value.absent(),
    required List<int> repeatDays,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       hour = Value(hour),
       minute = Value(minute),
       repeatDays = Value(repeatDays);
  static Insertable<Reminder> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? hour,
    Expression<int>? minute,
    Expression<bool>? isActive,
    Expression<String>? repeatDays,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (hour != null) 'hour': hour,
      if (minute != null) 'minute': minute,
      if (isActive != null) 'is_active': isActive,
      if (repeatDays != null) 'repeat_days': repeatDays,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RemindersCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<int>? hour,
    Value<int>? minute,
    Value<bool>? isActive,
    Value<List<int>>? repeatDays,
    Value<int>? rowid,
  }) {
    return RemindersCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      isActive: isActive ?? this.isActive,
      repeatDays: repeatDays ?? this.repeatDays,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (hour.present) {
      map['hour'] = Variable<int>(hour.value);
    }
    if (minute.present) {
      map['minute'] = Variable<int>(minute.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (repeatDays.present) {
      map['repeat_days'] = Variable<String>(
        $RemindersTable.$converterrepeatDays.toSql(repeatDays.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemindersCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('hour: $hour, ')
          ..write('minute: $minute, ')
          ..write('isActive: $isActive, ')
          ..write('repeatDays: $repeatDays, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WaterIntakesTable waterIntakes = $WaterIntakesTable(this);
  late final $RemindersTable reminders = $RemindersTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [waterIntakes, reminders];
}

typedef $$WaterIntakesTableCreateCompanionBuilder =
    WaterIntakesCompanion Function({
      required String id,
      required int volume,
      required String drinkType,
      required DateTime time,
      Value<int> rowid,
    });
typedef $$WaterIntakesTableUpdateCompanionBuilder =
    WaterIntakesCompanion Function({
      Value<String> id,
      Value<int> volume,
      Value<String> drinkType,
      Value<DateTime> time,
      Value<int> rowid,
    });

class $$WaterIntakesTableFilterComposer
    extends Composer<_$AppDatabase, $WaterIntakesTable> {
  $$WaterIntakesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get drinkType => $composableBuilder(
    column: $table.drinkType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WaterIntakesTableOrderingComposer
    extends Composer<_$AppDatabase, $WaterIntakesTable> {
  $$WaterIntakesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get drinkType => $composableBuilder(
    column: $table.drinkType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WaterIntakesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaterIntakesTable> {
  $$WaterIntakesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get volume =>
      $composableBuilder(column: $table.volume, builder: (column) => column);

  GeneratedColumn<String> get drinkType =>
      $composableBuilder(column: $table.drinkType, builder: (column) => column);

  GeneratedColumn<DateTime> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);
}

class $$WaterIntakesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WaterIntakesTable,
          WaterIntake,
          $$WaterIntakesTableFilterComposer,
          $$WaterIntakesTableOrderingComposer,
          $$WaterIntakesTableAnnotationComposer,
          $$WaterIntakesTableCreateCompanionBuilder,
          $$WaterIntakesTableUpdateCompanionBuilder,
          (
            WaterIntake,
            BaseReferences<_$AppDatabase, $WaterIntakesTable, WaterIntake>,
          ),
          WaterIntake,
          PrefetchHooks Function()
        > {
  $$WaterIntakesTableTableManager(_$AppDatabase db, $WaterIntakesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterIntakesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterIntakesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterIntakesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> volume = const Value.absent(),
                Value<String> drinkType = const Value.absent(),
                Value<DateTime> time = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterIntakesCompanion(
                id: id,
                volume: volume,
                drinkType: drinkType,
                time: time,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int volume,
                required String drinkType,
                required DateTime time,
                Value<int> rowid = const Value.absent(),
              }) => WaterIntakesCompanion.insert(
                id: id,
                volume: volume,
                drinkType: drinkType,
                time: time,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WaterIntakesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WaterIntakesTable,
      WaterIntake,
      $$WaterIntakesTableFilterComposer,
      $$WaterIntakesTableOrderingComposer,
      $$WaterIntakesTableAnnotationComposer,
      $$WaterIntakesTableCreateCompanionBuilder,
      $$WaterIntakesTableUpdateCompanionBuilder,
      (
        WaterIntake,
        BaseReferences<_$AppDatabase, $WaterIntakesTable, WaterIntake>,
      ),
      WaterIntake,
      PrefetchHooks Function()
    >;
typedef $$RemindersTableCreateCompanionBuilder =
    RemindersCompanion Function({
      required String id,
      required String title,
      required int hour,
      required int minute,
      Value<bool> isActive,
      required List<int> repeatDays,
      Value<int> rowid,
    });
typedef $$RemindersTableUpdateCompanionBuilder =
    RemindersCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<int> hour,
      Value<int> minute,
      Value<bool> isActive,
      Value<List<int>> repeatDays,
      Value<int> rowid,
    });

class $$RemindersTableFilterComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<int>, List<int>, String> get repeatDays =>
      $composableBuilder(
        column: $table.repeatDays,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );
}

class $$RemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minute => $composableBuilder(
    column: $table.minute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get repeatDays => $composableBuilder(
    column: $table.repeatDays,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get hour =>
      $composableBuilder(column: $table.hour, builder: (column) => column);

  GeneratedColumn<int> get minute =>
      $composableBuilder(column: $table.minute, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<int>, String> get repeatDays =>
      $composableBuilder(
        column: $table.repeatDays,
        builder: (column) => column,
      );
}

class $$RemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RemindersTable,
          Reminder,
          $$RemindersTableFilterComposer,
          $$RemindersTableOrderingComposer,
          $$RemindersTableAnnotationComposer,
          $$RemindersTableCreateCompanionBuilder,
          $$RemindersTableUpdateCompanionBuilder,
          (Reminder, BaseReferences<_$AppDatabase, $RemindersTable, Reminder>),
          Reminder,
          PrefetchHooks Function()
        > {
  $$RemindersTableTableManager(_$AppDatabase db, $RemindersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> minute = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<List<int>> repeatDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion(
                id: id,
                title: title,
                hour: hour,
                minute: minute,
                isActive: isActive,
                repeatDays: repeatDays,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required int hour,
                required int minute,
                Value<bool> isActive = const Value.absent(),
                required List<int> repeatDays,
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion.insert(
                id: id,
                title: title,
                hour: hour,
                minute: minute,
                isActive: isActive,
                repeatDays: repeatDays,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RemindersTable,
      Reminder,
      $$RemindersTableFilterComposer,
      $$RemindersTableOrderingComposer,
      $$RemindersTableAnnotationComposer,
      $$RemindersTableCreateCompanionBuilder,
      $$RemindersTableUpdateCompanionBuilder,
      (Reminder, BaseReferences<_$AppDatabase, $RemindersTable, Reminder>),
      Reminder,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WaterIntakesTableTableManager get waterIntakes =>
      $$WaterIntakesTableTableManager(_db, _db.waterIntakes);
  $$RemindersTableTableManager get reminders =>
      $$RemindersTableTableManager(_db, _db.reminders);
}
