import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/expense_dao.dart';
import '../models/expense_model.dart';

final expenseProvider =
    StateNotifierProvider.family<ExpenseNotifier, List<Expense>, int>(
  (ref, tripId) => ExpenseNotifier(tripId),
);

class ExpenseNotifier extends StateNotifier<List<Expense>> {
  final int tripId;
  final ExpenseDao _dao = ExpenseDao();

  ExpenseNotifier(this.tripId) : super([]) {
    _loadExpenses();
  }

  // 🔄 Load from DB
  Future<void> _loadExpenses() async {
    final expenses = await _dao.getExpensesByTrip(tripId);
    state = expenses;
  }

  // ➕ Add
  Future<void> addExpense(Expense expense) async {
    await _dao.insertExpense(expense);
    await _loadExpenses();
  }

  // ❌ Delete
  Future<void> deleteExpense(int expenseId) async {
    await _dao.deleteExpense(expenseId);
    await _loadExpenses();
  }

  // ✏️ Update
  Future<void> updateExpense(Expense expense) async {
    await _dao.updateExpense(expense);
    await _loadExpenses();
  }
}