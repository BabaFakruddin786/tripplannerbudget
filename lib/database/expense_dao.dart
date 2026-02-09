import 'package:sqflite/sqflite.dart';
import 'package:travel_expense_app/database/app_database.dart';
import '../models/expense_model.dart';

class ExpenseDao {
  // ➕ Insert
  Future<int> insertExpense(Expense expense) async {
    final db = await AppDatabase.instance;
    return await db.insert(
      'expenses',
      expense.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // 📥 Fetch by trip
  Future<List<Expense>> getExpensesByTrip(int tripId) async {
    final db = await AppDatabase.instance;
    final result = await db.query(
      'expenses',
      where: 'trip_id = ?',
      whereArgs: [tripId],
      orderBy: 'date ASC',
    );

    return result.map((e) => Expense.fromMap(e)).toList();
  }

  // ❌ Delete
  Future<void> deleteExpense(int id) async {
    final db = await AppDatabase.instance;
    await db.delete(
      'expenses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ✏️ Update
  Future<void> updateExpense(Expense expense) async {
    final db = await AppDatabase.instance;
    await db.update(
      'expenses',
      expense.toMap(),
      where: 'id = ?',
      whereArgs: [expense.id],
    );
  }
}