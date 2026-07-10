// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $StudentsTable extends Students with TableInfo<$StudentsTable, Student> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _fullNameMeta =
      const VerificationMeta('fullName');
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
      'full_name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 3, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _motherNameMeta =
      const VerificationMeta('motherName');
  @override
  late final GeneratedColumn<String> motherName = GeneratedColumn<String>(
      'mother_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _birthDateMeta =
      const VerificationMeta('birthDate');
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
      'birth_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _departmentMeta =
      const VerificationMeta('department');
  @override
  late final GeneratedColumn<String> department = GeneratedColumn<String>(
      'department', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _gradeMeta = const VerificationMeta('grade');
  @override
  late final GeneratedColumn<String> grade = GeneratedColumn<String>(
      'grade', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _previousSchoolMeta =
      const VerificationMeta('previousSchool');
  @override
  late final GeneratedColumn<String> previousSchool = GeneratedColumn<String>(
      'previous_school', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _hostSchoolMeta =
      const VerificationMeta('hostSchool');
  @override
  late final GeneratedColumn<String> hostSchool = GeneratedColumn<String>(
      'host_school', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
      'phone', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addressMeta =
      const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
      'address', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _imagePathMeta =
      const VerificationMeta('imagePath');
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
      'image_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        fullName,
        motherName,
        birthDate,
        department,
        grade,
        previousSchool,
        hostSchool,
        phone,
        address,
        imagePath,
        notes
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'students';
  @override
  VerificationContext validateIntegrity(Insertable<Student> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('full_name')) {
      context.handle(_fullNameMeta,
          fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta));
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('mother_name')) {
      context.handle(
          _motherNameMeta,
          motherName.isAcceptableOrUnknown(
              data['mother_name']!, _motherNameMeta));
    } else if (isInserting) {
      context.missing(_motherNameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(_birthDateMeta,
          birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta));
    } else if (isInserting) {
      context.missing(_birthDateMeta);
    }
    if (data.containsKey('department')) {
      context.handle(
          _departmentMeta,
          department.isAcceptableOrUnknown(
              data['department']!, _departmentMeta));
    } else if (isInserting) {
      context.missing(_departmentMeta);
    }
    if (data.containsKey('grade')) {
      context.handle(
          _gradeMeta, grade.isAcceptableOrUnknown(data['grade']!, _gradeMeta));
    } else if (isInserting) {
      context.missing(_gradeMeta);
    }
    if (data.containsKey('previous_school')) {
      context.handle(
          _previousSchoolMeta,
          previousSchool.isAcceptableOrUnknown(
              data['previous_school']!, _previousSchoolMeta));
    } else if (isInserting) {
      context.missing(_previousSchoolMeta);
    }
    if (data.containsKey('host_school')) {
      context.handle(
          _hostSchoolMeta,
          hostSchool.isAcceptableOrUnknown(
              data['host_school']!, _hostSchoolMeta));
    } else if (isInserting) {
      context.missing(_hostSchoolMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
          _phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta,
          address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('image_path')) {
      context.handle(_imagePathMeta,
          imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta));
    } else if (isInserting) {
      context.missing(_imagePathMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Student map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Student(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      fullName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}full_name'])!,
      motherName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mother_name'])!,
      birthDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}birth_date'])!,
      department: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}department'])!,
      grade: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}grade'])!,
      previousSchool: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}previous_school'])!,
      hostSchool: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}host_school'])!,
      phone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}phone'])!,
      address: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}address'])!,
      imagePath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}image_path'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes']),
    );
  }

  @override
  $StudentsTable createAlias(String alias) {
    return $StudentsTable(attachedDatabase, alias);
  }
}

class Student extends DataClass implements Insertable<Student> {
  final int id;
  final String fullName;
  final String motherName;
  final DateTime birthDate;
  final String department;
  final String grade;
  final String previousSchool;
  final String hostSchool;
  final String phone;
  final String address;
  final String imagePath;
  final String? notes;
  const Student(
      {required this.id,
      required this.fullName,
      required this.motherName,
      required this.birthDate,
      required this.department,
      required this.grade,
      required this.previousSchool,
      required this.hostSchool,
      required this.phone,
      required this.address,
      required this.imagePath,
      this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['full_name'] = Variable<String>(fullName);
    map['mother_name'] = Variable<String>(motherName);
    map['birth_date'] = Variable<DateTime>(birthDate);
    map['department'] = Variable<String>(department);
    map['grade'] = Variable<String>(grade);
    map['previous_school'] = Variable<String>(previousSchool);
    map['host_school'] = Variable<String>(hostSchool);
    map['phone'] = Variable<String>(phone);
    map['address'] = Variable<String>(address);
    map['image_path'] = Variable<String>(imagePath);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  StudentsCompanion toCompanion(bool nullToAbsent) {
    return StudentsCompanion(
      id: Value(id),
      fullName: Value(fullName),
      motherName: Value(motherName),
      birthDate: Value(birthDate),
      department: Value(department),
      grade: Value(grade),
      previousSchool: Value(previousSchool),
      hostSchool: Value(hostSchool),
      phone: Value(phone),
      address: Value(address),
      imagePath: Value(imagePath),
      notes:
          notes == null && nullToAbsent ? const Value.absent() : Value(notes),
    );
  }

  factory Student.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Student(
      id: serializer.fromJson<int>(json['id']),
      fullName: serializer.fromJson<String>(json['fullName']),
      motherName: serializer.fromJson<String>(json['motherName']),
      birthDate: serializer.fromJson<DateTime>(json['birthDate']),
      department: serializer.fromJson<String>(json['department']),
      grade: serializer.fromJson<String>(json['grade']),
      previousSchool: serializer.fromJson<String>(json['previousSchool']),
      hostSchool: serializer.fromJson<String>(json['hostSchool']),
      phone: serializer.fromJson<String>(json['phone']),
      address: serializer.fromJson<String>(json['address']),
      imagePath: serializer.fromJson<String>(json['imagePath']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fullName': serializer.toJson<String>(fullName),
      'motherName': serializer.toJson<String>(motherName),
      'birthDate': serializer.toJson<DateTime>(birthDate),
      'department': serializer.toJson<String>(department),
      'grade': serializer.toJson<String>(grade),
      'previousSchool': serializer.toJson<String>(previousSchool),
      'hostSchool': serializer.toJson<String>(hostSchool),
      'phone': serializer.toJson<String>(phone),
      'address': serializer.toJson<String>(address),
      'imagePath': serializer.toJson<String>(imagePath),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Student copyWith(
          {int? id,
          String? fullName,
          String? motherName,
          DateTime? birthDate,
          String? department,
          String? grade,
          String? previousSchool,
          String? hostSchool,
          String? phone,
          String? address,
          String? imagePath,
          Value<String?> notes = const Value.absent()}) =>
      Student(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        motherName: motherName ?? this.motherName,
        birthDate: birthDate ?? this.birthDate,
        department: department ?? this.department,
        grade: grade ?? this.grade,
        previousSchool: previousSchool ?? this.previousSchool,
        hostSchool: hostSchool ?? this.hostSchool,
        phone: phone ?? this.phone,
        address: address ?? this.address,
        imagePath: imagePath ?? this.imagePath,
        notes: notes.present ? notes.value : this.notes,
      );
  Student copyWithCompanion(StudentsCompanion data) {
    return Student(
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      motherName:
          data.motherName.present ? data.motherName.value : this.motherName,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      department:
          data.department.present ? data.department.value : this.department,
      grade: data.grade.present ? data.grade.value : this.grade,
      previousSchool: data.previousSchool.present
          ? data.previousSchool.value
          : this.previousSchool,
      hostSchool:
          data.hostSchool.present ? data.hostSchool.value : this.hostSchool,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Student(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('motherName: $motherName, ')
          ..write('birthDate: $birthDate, ')
          ..write('department: $department, ')
          ..write('grade: $grade, ')
          ..write('previousSchool: $previousSchool, ')
          ..write('hostSchool: $hostSchool, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('imagePath: $imagePath, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      fullName,
      motherName,
      birthDate,
      department,
      grade,
      previousSchool,
      hostSchool,
      phone,
      address,
      imagePath,
      notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Student &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.motherName == this.motherName &&
          other.birthDate == this.birthDate &&
          other.department == this.department &&
          other.grade == this.grade &&
          other.previousSchool == this.previousSchool &&
          other.hostSchool == this.hostSchool &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.imagePath == this.imagePath &&
          other.notes == this.notes);
}

class StudentsCompanion extends UpdateCompanion<Student> {
  final Value<int> id;
  final Value<String> fullName;
  final Value<String> motherName;
  final Value<DateTime> birthDate;
  final Value<String> department;
  final Value<String> grade;
  final Value<String> previousSchool;
  final Value<String> hostSchool;
  final Value<String> phone;
  final Value<String> address;
  final Value<String> imagePath;
  final Value<String?> notes;
  const StudentsCompanion({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.motherName = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.department = const Value.absent(),
    this.grade = const Value.absent(),
    this.previousSchool = const Value.absent(),
    this.hostSchool = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.notes = const Value.absent(),
  });
  StudentsCompanion.insert({
    this.id = const Value.absent(),
    required String fullName,
    required String motherName,
    required DateTime birthDate,
    required String department,
    required String grade,
    required String previousSchool,
    required String hostSchool,
    required String phone,
    required String address,
    required String imagePath,
    this.notes = const Value.absent(),
  })  : fullName = Value(fullName),
        motherName = Value(motherName),
        birthDate = Value(birthDate),
        department = Value(department),
        grade = Value(grade),
        previousSchool = Value(previousSchool),
        hostSchool = Value(hostSchool),
        phone = Value(phone),
        address = Value(address),
        imagePath = Value(imagePath);
  static Insertable<Student> custom({
    Expression<int>? id,
    Expression<String>? fullName,
    Expression<String>? motherName,
    Expression<DateTime>? birthDate,
    Expression<String>? department,
    Expression<String>? grade,
    Expression<String>? previousSchool,
    Expression<String>? hostSchool,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? imagePath,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (motherName != null) 'mother_name': motherName,
      if (birthDate != null) 'birth_date': birthDate,
      if (department != null) 'department': department,
      if (grade != null) 'grade': grade,
      if (previousSchool != null) 'previous_school': previousSchool,
      if (hostSchool != null) 'host_school': hostSchool,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (imagePath != null) 'image_path': imagePath,
      if (notes != null) 'notes': notes,
    });
  }

  StudentsCompanion copyWith(
      {Value<int>? id,
      Value<String>? fullName,
      Value<String>? motherName,
      Value<DateTime>? birthDate,
      Value<String>? department,
      Value<String>? grade,
      Value<String>? previousSchool,
      Value<String>? hostSchool,
      Value<String>? phone,
      Value<String>? address,
      Value<String>? imagePath,
      Value<String?>? notes}) {
    return StudentsCompanion(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      motherName: motherName ?? this.motherName,
      birthDate: birthDate ?? this.birthDate,
      department: department ?? this.department,
      grade: grade ?? this.grade,
      previousSchool: previousSchool ?? this.previousSchool,
      hostSchool: hostSchool ?? this.hostSchool,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      imagePath: imagePath ?? this.imagePath,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (motherName.present) {
      map['mother_name'] = Variable<String>(motherName.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (department.present) {
      map['department'] = Variable<String>(department.value);
    }
    if (grade.present) {
      map['grade'] = Variable<String>(grade.value);
    }
    if (previousSchool.present) {
      map['previous_school'] = Variable<String>(previousSchool.value);
    }
    if (hostSchool.present) {
      map['host_school'] = Variable<String>(hostSchool.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentsCompanion(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('motherName: $motherName, ')
          ..write('birthDate: $birthDate, ')
          ..write('department: $department, ')
          ..write('grade: $grade, ')
          ..write('previousSchool: $previousSchool, ')
          ..write('hostSchool: $hostSchool, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('imagePath: $imagePath, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $StudentsTable students = $StudentsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [students];
}

typedef $$StudentsTableCreateCompanionBuilder = StudentsCompanion Function({
  Value<int> id,
  required String fullName,
  required String motherName,
  required DateTime birthDate,
  required String department,
  required String grade,
  required String previousSchool,
  required String hostSchool,
  required String phone,
  required String address,
  required String imagePath,
  Value<String?> notes,
});
typedef $$StudentsTableUpdateCompanionBuilder = StudentsCompanion Function({
  Value<int> id,
  Value<String> fullName,
  Value<String> motherName,
  Value<DateTime> birthDate,
  Value<String> department,
  Value<String> grade,
  Value<String> previousSchool,
  Value<String> hostSchool,
  Value<String> phone,
  Value<String> address,
  Value<String> imagePath,
  Value<String?> notes,
});

class $$StudentsTableFilterComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get motherName => $composableBuilder(
      column: $table.motherName, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
      column: $table.birthDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get department => $composableBuilder(
      column: $table.department, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get grade => $composableBuilder(
      column: $table.grade, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get previousSchool => $composableBuilder(
      column: $table.previousSchool,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hostSchool => $composableBuilder(
      column: $table.hostSchool, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imagePath => $composableBuilder(
      column: $table.imagePath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));
}

class $$StudentsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fullName => $composableBuilder(
      column: $table.fullName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get motherName => $composableBuilder(
      column: $table.motherName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
      column: $table.birthDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get department => $composableBuilder(
      column: $table.department, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get grade => $composableBuilder(
      column: $table.grade, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get previousSchool => $composableBuilder(
      column: $table.previousSchool,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hostSchool => $composableBuilder(
      column: $table.hostSchool, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone => $composableBuilder(
      column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address => $composableBuilder(
      column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imagePath => $composableBuilder(
      column: $table.imagePath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));
}

class $$StudentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudentsTable> {
  $$StudentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get motherName => $composableBuilder(
      column: $table.motherName, builder: (column) => column);

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get department => $composableBuilder(
      column: $table.department, builder: (column) => column);

  GeneratedColumn<String> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<String> get previousSchool => $composableBuilder(
      column: $table.previousSchool, builder: (column) => column);

  GeneratedColumn<String> get hostSchool => $composableBuilder(
      column: $table.hostSchool, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$StudentsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StudentsTable,
    Student,
    $$StudentsTableFilterComposer,
    $$StudentsTableOrderingComposer,
    $$StudentsTableAnnotationComposer,
    $$StudentsTableCreateCompanionBuilder,
    $$StudentsTableUpdateCompanionBuilder,
    (Student, BaseReferences<_$AppDatabase, $StudentsTable, Student>),
    Student,
    PrefetchHooks Function()> {
  $$StudentsTableTableManager(_$AppDatabase db, $StudentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> fullName = const Value.absent(),
            Value<String> motherName = const Value.absent(),
            Value<DateTime> birthDate = const Value.absent(),
            Value<String> department = const Value.absent(),
            Value<String> grade = const Value.absent(),
            Value<String> previousSchool = const Value.absent(),
            Value<String> hostSchool = const Value.absent(),
            Value<String> phone = const Value.absent(),
            Value<String> address = const Value.absent(),
            Value<String> imagePath = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) =>
              StudentsCompanion(
            id: id,
            fullName: fullName,
            motherName: motherName,
            birthDate: birthDate,
            department: department,
            grade: grade,
            previousSchool: previousSchool,
            hostSchool: hostSchool,
            phone: phone,
            address: address,
            imagePath: imagePath,
            notes: notes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String fullName,
            required String motherName,
            required DateTime birthDate,
            required String department,
            required String grade,
            required String previousSchool,
            required String hostSchool,
            required String phone,
            required String address,
            required String imagePath,
            Value<String?> notes = const Value.absent(),
          }) =>
              StudentsCompanion.insert(
            id: id,
            fullName: fullName,
            motherName: motherName,
            birthDate: birthDate,
            department: department,
            grade: grade,
            previousSchool: previousSchool,
            hostSchool: hostSchool,
            phone: phone,
            address: address,
            imagePath: imagePath,
            notes: notes,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$StudentsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StudentsTable,
    Student,
    $$StudentsTableFilterComposer,
    $$StudentsTableOrderingComposer,
    $$StudentsTableAnnotationComposer,
    $$StudentsTableCreateCompanionBuilder,
    $$StudentsTableUpdateCompanionBuilder,
    (Student, BaseReferences<_$AppDatabase, $StudentsTable, Student>),
    Student,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$StudentsTableTableManager get students =>
      $$StudentsTableTableManager(_db, _db.students);
}
