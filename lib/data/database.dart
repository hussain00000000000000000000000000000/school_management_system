import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'database.g.dart';

// ============================================================
// جدول الطلاب
// ============================================================
class Students extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get fullName => text().withLength(min: 3, max: 100)();
  TextColumn get motherName => text()();
  DateTimeColumn get birthDate => dateTime()();
  TextColumn get department => text()();
  TextColumn get grade => text()();
  TextColumn get previousSchool => text()();
  TextColumn get hostSchool => text()();
  TextColumn get phone => text()();
  TextColumn get address => text()();
  TextColumn get imagePath => text()();
  TextColumn get notes => text().nullable()();
}

// ============================================================
// قاعدة البيانات الرئيسية
// ============================================================
@DriftDatabase(tables: [Students])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<int> insertStudent(StudentsCompanion entry) =>
      into(students).insert(entry);

  Future<List<Student>> getAllStudents() {
    return select(students).get();
  }

  Future<List<Student>> searchStudentByName(String query) {
    return (select(students)..where((s) => s.fullName.contains(query))).get();
  }

  Future<Student?> getStudentById(int id) {
    return (select(students)..where((s) => s.id.equals(id))).getSingleOrNull();
  }

  Future<int> deleteStudent(int id) {
    return (delete(students)..where((s) => s.id.equals(id))).go();
  }

  // ✅ تصحيح: id أولاً، ثم entry
  Future<int> updateStudent(int id, StudentsCompanion entry) {
    return (update(students)..where((s) => s.id.equals(id))).write(entry);
  }
}

// ============================================================
// اتصال قاعدة البيانات
// ============================================================
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'school_management.db'));
    return NativeDatabase(file);
  });
}

// ============================================================
// إنشاء نسخة من قاعدة البيانات (Singleton)
// ============================================================
final AppDatabase database = AppDatabase();
