import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/expense_model.dart';
import '../repositories/expense_repository.dart';
import 'expense_state.dart';

class ExpenseCubit extends Cubit<ExpenseState> {
  final ExpenseRepository _repository;
  List<ExpenseModel> _allExpenses = [];

  String _searchQuery = '';
  String _selectedCategory = 'الكل';
  DateFilterOption _dateFilter = DateFilterOption.allTime;
  DateTimeRange? _customDateRange;
  ExpenseSortOption _sortOption = ExpenseSortOption.newest;

  ExpenseCubit(this._repository) : super(const ExpenseInitial());

  /// الحصول على آخر حالة ناجحة، حتى لو كانت الحالة الحالية ExpenseOperationError
  ExpenseSuccess? _getPreviousSuccessState() {
    final currentState = state;

    if (currentState is ExpenseSuccess) {
      return currentState;
    }

    if (currentState is ExpenseOperationError) {
      return currentState.previousState;
    }

    return null;
  }

  /// جلب جميع المصروفات
  Future<void> fetchExpenses() async {
    emit(const ExpenseLoading());

    try {
      _allExpenses = await _repository.getAllExpenses();
      _applyFilterAndEmit();
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }

  /// البحث في المصروفات بواسطة العنوان والملاحظة
  void searchExpenses(String query) {
    _searchQuery = query.trim();
    _applyFilterAndEmit();
  }

  /// مسح نص البحث
  void clearSearch() {
    _searchQuery = '';
    _applyFilterAndEmit();
  }

  /// تحديد تصنيف الفلترة
  void setCategoryFilter(String category) {
    _selectedCategory = category;
    _applyFilterAndEmit();
  }

  /// تحديد فلتر التاريخ
  void setDateFilter(DateFilterOption option, {DateTimeRange? customRange}) {
    _dateFilter = option;

    if (option == DateFilterOption.customRange && customRange != null) {
      _customDateRange = customRange;
    } else if (option != DateFilterOption.customRange) {
      _customDateRange = null;
    }

    _applyFilterAndEmit();
  }

  /// تحديد خيار الترتيب
  void setSortOption(ExpenseSortOption option) {
    _sortOption = option;
    _applyFilterAndEmit();
  }

  /// إعادة ضبط جميع الفلاتر والترتيب
  void clearFilters() {
    _selectedCategory = 'الكل';
    _dateFilter = DateFilterOption.allTime;
    _customDateRange = null;
    _sortOption = ExpenseSortOption.newest;
    _applyFilterAndEmit();
  }

  /// مسح البحث والفلاتر والترتيب
  void resetAll() {
    _searchQuery = '';
    _selectedCategory = 'الكل';
    _dateFilter = DateFilterOption.allTime;
    _customDateRange = null;
    _sortOption = ExpenseSortOption.newest;
    _applyFilterAndEmit();
  }

  /// تطبيق البحث والفلاتر والترتيب وإصدار الحالة
  void _applyFilterAndEmit() {
    List<ExpenseModel> result = List.from(_allExpenses);

    // 1. Search Filter
    if (_searchQuery.isNotEmpty) {
      final queryLower = _searchQuery.toLowerCase();

      result = result.where((expense) {
        final titleMatch = expense.title.toLowerCase().contains(queryLower);

        final noteMatch =
            expense.note != null &&
            expense.note!.toLowerCase().contains(queryLower);

        return titleMatch || noteMatch;
      }).toList();
    }

    // 2. Category Filter
    if (_selectedCategory != 'الكل') {
      result = result
          .where((expense) => expense.category == _selectedCategory)
          .toList();
    }

    // 3. Date Filter
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);

    switch (_dateFilter) {
      case DateFilterOption.allTime:
        break;

      case DateFilterOption.today:
        result = result.where((expense) {
          return expense.date.year == now.year &&
              expense.date.month == now.month &&
              expense.date.day == now.day;
        }).toList();
        break;

      case DateFilterOption.yesterday:
        final yesterday = now.subtract(const Duration(days: 1));

        result = result.where((expense) {
          return expense.date.year == yesterday.year &&
              expense.date.month == yesterday.month &&
              expense.date.day == yesterday.day;
        }).toList();
        break;

      case DateFilterOption.thisWeek:
        final startOfWeek = todayStart.subtract(
          Duration(days: now.weekday - 1),
        );

        final endOfWeek = startOfWeek
            .add(const Duration(days: 7))
            .subtract(const Duration(milliseconds: 1));

        result = result.where((expense) {
          return expense.date.isAfter(
                startOfWeek.subtract(const Duration(milliseconds: 1)),
              ) &&
              expense.date.isBefore(endOfWeek);
        }).toList();
        break;

      case DateFilterOption.thisMonth:
        result = result.where((expense) {
          return expense.date.year == now.year &&
              expense.date.month == now.month;
        }).toList();
        break;

      case DateFilterOption.customRange:
        if (_customDateRange != null) {
          final rangeStart = DateTime(
            _customDateRange!.start.year,
            _customDateRange!.start.month,
            _customDateRange!.start.day,
          );

          final rangeEnd = DateTime(
            _customDateRange!.end.year,
            _customDateRange!.end.month,
            _customDateRange!.end.day,
            23,
            59,
            59,
            999,
          );

          result = result.where((expense) {
            return (expense.date.isAfter(rangeStart) ||
                    expense.date.isAtSameMomentAs(rangeStart)) &&
                (expense.date.isBefore(rangeEnd) ||
                    expense.date.isAtSameMomentAs(rangeEnd));
          }).toList();
        }
        break;
    }

    // 4. Sorting
    switch (_sortOption) {
      case ExpenseSortOption.newest:
        result.sort((a, b) => b.date.compareTo(a.date));
        break;

      case ExpenseSortOption.oldest:
        result.sort((a, b) => a.date.compareTo(b.date));
        break;

      case ExpenseSortOption.highestAmount:
        result.sort((a, b) => b.amount.compareTo(a.amount));
        break;

      case ExpenseSortOption.lowestAmount:
        result.sort((a, b) => a.amount.compareTo(b.amount));
        break;
    }

    emit(
      ExpenseSuccess(
        result,
        searchQuery: _searchQuery,
        selectedCategory: _selectedCategory,
        dateFilter: _dateFilter,
        customDateRange: _customDateRange,
        sortOption: _sortOption,
      ),
    );
  }

  /// إضافة مصروف جديد
  Future<bool> addExpense(ExpenseModel expense) async {
    final previousState = _getPreviousSuccessState();

    if (previousState == null) return false;

    late final int insertedId;

    try {
      insertedId = await _repository.addExpense(expense);
    } catch (e) {
      emit(
        ExpenseOperationError(
          previousState: previousState,
          message: e.toString(),
          operation: ExpenseOperationType.add,
        ),
      );

      return false;
    }

    // إضافة المصروف مع ID الذي أعادته SQLite
    final savedExpense = expense.copyWith(id: insertedId);
    _allExpenses.add(savedExpense);

    _applyFilterAndEmit();

    return true;
  }

  /// تعديل مصروف قائم
  Future<bool> updateExpense(ExpenseModel expense) async {
    final previousState = _getPreviousSuccessState();

    if (previousState == null) return false;

    late final int updatedRows;

    try {
      if (expense.id == null) {
        throw ArgumentError('Cannot update an expense without an ID.');
      }

      updatedRows = await _repository.updateExpense(expense);

      if (updatedRows != 1) {
        throw StateError(
          'Update failed: expected 1 affected row, got $updatedRows.',
        );
      }
    } catch (e) {
      emit(
        ExpenseOperationError(
          previousState: previousState,
          message: e.toString(),
          operation: ExpenseOperationType.update,
        ),
      );

      return false;
    }

    // استبدال المصروف القديم بالمصروف المعدّل باستخدام ID
    final index = _allExpenses.indexWhere((item) => item.id == expense.id);

    if (index != -1) {
      _allExpenses[index] = expense;
    } else {
      // مزامنة القائمة إذا لم يكن السجل موجوداً في الذاكرة
      _allExpenses.add(expense);
    }

    _applyFilterAndEmit();

    return true;
  }

  /// حذف مصروف
  Future<bool> deleteExpense(int id) async {
    final previousState = _getPreviousSuccessState();

    if (previousState == null) return false;

    late final int deletedRows;

    try {
      deletedRows = await _repository.deleteExpense(id);

      if (deletedRows != 1) {
        throw StateError(
          'Delete failed: expected 1 affected row, got $deletedRows.',
        );
      }
    } catch (e) {
      emit(
        ExpenseOperationError(
          previousState: previousState,
          message: e.toString(),
          operation: ExpenseOperationType.delete,
        ),
      );

      return false;
    }

    // إزالة المصروف من القائمة باستخدام ID
    _allExpenses.removeWhere((expense) => expense.id == id);

    _applyFilterAndEmit();

    return true;
  }
}
