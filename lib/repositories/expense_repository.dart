import 'package:expense_tracker/data/database_helper.dart';
import 'package:expense_tracker/models/expense_model.dart';

class ExpenseRepository {
  final DatabaseHelper _dbHelper;

  ExpenseRepository({required DatabaseHelper dbHelper}) : _dbHelper = dbHelper;

  /// جلب جميع المصروفات
  Future<List<ExpenseModel>> getAllExpenses() {
    return _dbHelper.getAllExpenses();
  }

  /// جلب مصروف بواسطة الرقم المعرف (id)
  Future<ExpenseModel?> getExpenseById(int id) {
    return _dbHelper.getExpenseById(id);
  }

  /// إضافة مصروف جديد
  Future<int> addExpense(ExpenseModel expense) {
    return _dbHelper.insertExpense(expense);
  }

  /// تعديل مصروف موجود
  Future<int> updateExpense(ExpenseModel expense) {
    return _dbHelper.updateExpense(expense);
  }

  /// حذف مصروف بواسطة الرقم المعرف (id)
  Future<int> deleteExpense(int id) {
    return _dbHelper.deleteExpense(id);
  }
}
