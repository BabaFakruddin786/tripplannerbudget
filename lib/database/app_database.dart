import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static Database? _db;

  static Future<Database> get instance async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  static Future<Database> _init() async {
    final path = join(await getDatabasesPath(), 'travel_expense.db');
    return openDatabase(path, version: 1, onCreate: _createTables);
  }

  static Future<void> _createTables(Database db, int version) async {
  await db.execute('''
    CREATE TABLE trips (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT,
      start_date TEXT,
      end_date TEXT,
      budget REAL,
      status TEXT
    )
  ''');

  await db.execute('''
    CREATE TABLE members (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      trip_id INTEGER,
      name TEXT
    )
  ''');

  // 🔥 NEW EXPENSES TABLE
  await db.execute('''
    CREATE TABLE expenses (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      trip_id INTEGER NOT NULL,
      title TEXT NOT NULL,
      amount REAL NOT NULL,
      paid_by_member_id INTEGER NOT NULL,
      date TEXT NOT NULL,
      payment_mode TEXT,
      note TEXT,
      receipt_path TEXT,
      created_at TEXT
    )
  ''');
}
}
