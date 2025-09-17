// file: lib/database_helper.dart

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'cat_model.dart';

class DatabaseHelper {
  // สร้าง Instance ของคลาสนี้แบบ Singleton
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  // เมธอดสำหรับเชื่อมต่อฐานข้อมูล
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // เมธอดสำหรับเริ่มต้นสร้างไฟล์ฐานข้อมูล
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'cats_database.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  // เมธอดที่จะถูกเรียกเมื่อฐานข้อมูลถูกสร้างขึ้นครั้งแรก
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cats (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        breed TEXT NOT NULL,
        age INTEGER NOT NULL,
        price REAL NOT NULL
      )
    ''');
  }

  // ----- CRUD Operations -----

  // C - Create: เพิ่มข้อมูลแมว
  Future<int> insertCat(Cat cat) async {
    Database db = await database;
    return await db.insert('cats', cat.toMap());
  }

  // R - Read: ดึงข้อมูลแมวทั้งหมด
  Future<List<Cat>> getCats() async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query('cats');

    return List.generate(maps.length, (i) {
      return Cat.fromMap(maps[i]);
    });
  }

  // U - Update: แก้ไขข้อมูลแมว
  Future<int> updateCat(Cat cat) async {
    Database db = await database;
    return await db.update(
      'cats',
      cat.toMap(),
      where: 'id = ?',
      whereArgs: [cat.id],
    );
  }

  // D - Delete: ลบข้อมูลแมว
  Future<int> deleteCat(int id) async {
    Database db = await database;
    return await db.delete(
      'cats',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}