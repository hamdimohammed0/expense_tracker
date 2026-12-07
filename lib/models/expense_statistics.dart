import 'package:expense_tracker/models/expense_model.dart';

class ExpenseStatistics {
  final double total;
  final int count;
  final double average;
  final double highest;
  final double lowest;
  final List<CategoryExpenseStatistics> categoryStatistics;

  const ExpenseStatistics({
    required this.total,
    required this.count,
    required this.average,
    required this.highest,
    required this.lowest,
    required this.categoryStatistics,
  });

  factory ExpenseStatistics.fromExpenses(List<ExpenseModel> expenses) {
    if (expenses.isEmpty) {
      return const ExpenseStatistics(
        total: 0.0,
        count: 0,
        average: 0.0,
        highest: 0.0,
        lowest: 0.0,
        categoryStatistics: [],
      );
    }

    final count = expenses.length;

    final total = expenses.fold<double>(
      0.0,
      (sum, expense) => sum + expense.amount,
    );

    final average = total / count;

    final amounts = expenses.map((expense) => expense.amount);

    final highest = amounts.reduce((a, b) => a > b ? a : b);
    final lowest = amounts.reduce((a, b) => a < b ? a : b);

    final Map<String, double> categoryTotals = {};

    for (final expense in expenses) {
      categoryTotals[expense.category] =
          (categoryTotals[expense.category] ?? 0.0) + expense.amount;
    }

    final categoryStatistics = categoryTotals.entries.map((entry) {
      final percentage = total > 0 ? (entry.value / total) * 100 : 0.0;

      return CategoryExpenseStatistics(
        category: entry.key,
        totalAmount: entry.value,
        percentage: percentage,
      );
    }).toList()..sort((a, b) => b.totalAmount.compareTo(a.totalAmount));

    return ExpenseStatistics(
      total: total,
      count: count,
      average: average,
      highest: highest,
      lowest: lowest,
      categoryStatistics: categoryStatistics,
    );
  }
}

class CategoryExpenseStatistics {
  final String category;
  final double totalAmount;
  final double percentage;

  const CategoryExpenseStatistics({
    required this.category,
    required this.totalAmount,
    required this.percentage,
  });
}
