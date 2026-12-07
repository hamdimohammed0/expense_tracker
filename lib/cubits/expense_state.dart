import 'package:expense_tracker/models/expense_model.dart';
import 'package:flutter/material.dart';

enum DateFilterOption {
  allTime,
  today,
  yesterday,
  thisWeek,
  thisMonth,
  customRange,
}

enum ExpenseSortOption { newest, oldest, highestAmount, lowestAmount }

abstract class ExpenseState {
  const ExpenseState();
}

class ExpenseInitial extends ExpenseState {
  const ExpenseInitial();
}

class ExpenseLoading extends ExpenseState {
  const ExpenseLoading();
}

class ExpenseSuccess extends ExpenseState {
  final List<ExpenseModel> expenses;
  final String searchQuery;
  final String selectedCategory;
  final DateFilterOption dateFilter;
  final DateTimeRange? customDateRange;
  final ExpenseSortOption sortOption;

  const ExpenseSuccess(
    this.expenses, {
    this.searchQuery = '',
    this.selectedCategory = 'الكل',
    this.dateFilter = DateFilterOption.allTime,
    this.customDateRange,
    this.sortOption = ExpenseSortOption.newest,
  });

  bool get hasActiveFilters =>
      searchQuery.isNotEmpty ||
      selectedCategory != 'الكل' ||
      dateFilter != DateFilterOption.allTime ||
      sortOption != ExpenseSortOption.newest;
}

class ExpenseError extends ExpenseState {
  final String message;

  const ExpenseError(this.message);
}

enum ExpenseOperationType { add, update, delete }

class ExpenseOperationError extends ExpenseState {
  final ExpenseSuccess previousState;
  final String message;
  final ExpenseOperationType operation;

  const ExpenseOperationError({
    required this.previousState,
    required this.message,
    required this.operation,
  });
}
