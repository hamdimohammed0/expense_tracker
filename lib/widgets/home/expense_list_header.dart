import 'package:flutter/material.dart';
import 'package:expense_tracker/cubits/expense_state.dart';

class ExpenseListHeader extends StatelessWidget {
  final bool hasActiveFilters;
  final ExpenseSortOption sortOption;
  final ValueChanged<ExpenseSortOption> onSortSelected;
  final VoidCallback onResetFilters;

  const ExpenseListHeader({
    super.key,
    required this.hasActiveFilters,
    required this.sortOption,
    required this.onSortSelected,
    required this.onResetFilters,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            hasActiveFilters ? 'النتائج المفلترة' : 'المصروفات الأخيرة',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              PopupMenuButton<ExpenseSortOption>(
                initialValue: sortOption,
                onSelected: onSortSelected,
                icon: const Icon(Icons.sort, size: 20),
                tooltip: 'ترتيب المصروفات',
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: ExpenseSortOption.newest,
                    child: Text('الأحدث أولاً'),
                  ),
                  const PopupMenuItem(
                    value: ExpenseSortOption.oldest,
                    child: Text('الأقدم أولاً'),
                  ),
                  const PopupMenuItem(
                    value: ExpenseSortOption.highestAmount,
                    child: Text('الأعلى مبلغاً'),
                  ),
                  const PopupMenuItem(
                    value: ExpenseSortOption.lowestAmount,
                    child: Text('الأقل مبلغاً'),
                  ),
                ],
              ),
              if (hasActiveFilters)
                TextButton.icon(
                  onPressed: onResetFilters,
                  icon: const Icon(Icons.refresh, size: 16),
                  label: const Text('إعادة ضبط'),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
