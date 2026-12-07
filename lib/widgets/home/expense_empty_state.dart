import 'package:flutter/material.dart';

class ExpenseEmptyState extends StatelessWidget {
  final bool hasActiveFilters;
  final VoidCallback onResetFilters;
  final VoidCallback onAddExpense;

  const ExpenseEmptyState({
    super.key,
    required this.hasActiveFilters,
    required this.onResetFilters,
    required this.onAddExpense,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                hasActiveFilters
                    ? Icons.search_off
                    : Icons.receipt_long_outlined,
                size: 64,
                color: Theme.of(context).colorScheme.outline,
              ),
              const SizedBox(height: 12),
              Text(
                hasActiveFilters
                    ? 'لا توجد مصروفات مطابقة للفلاتر'
                    : 'لا توجد مصروفات بعد',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: hasActiveFilters ? onResetFilters : onAddExpense,
                icon: Icon(hasActiveFilters ? Icons.filter_alt_off : Icons.add),
                label: Text(
                  hasActiveFilters ? 'إعادة ضبط الفلاتر' : 'إضافة مصروف',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
