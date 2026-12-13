import 'package:expense_tracker/l10n/generated/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            hasActiveFilters ? l10n.filteredResults : l10n.recentExpenses,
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
                tooltip: l10n.sortExpenses,
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: ExpenseSortOption.newest,
                    child: Text(l10n.newestFirst),
                  ),
                  PopupMenuItem(
                    value: ExpenseSortOption.oldest,
                    child: Text(l10n.oldestFirst),
                  ),
                  PopupMenuItem(
                    value: ExpenseSortOption.highestAmount,
                    child: Text(l10n.highestAmount),
                  ),
                  PopupMenuItem(
                    value: ExpenseSortOption.lowestAmount,
                    child: Text(l10n.lowestAmount),
                  ),
                ],
              ),
              if (hasActiveFilters)
                TextButton.icon(
                  onPressed: onResetFilters,
                  icon: const Icon(Icons.refresh, size: 16),
                  label: Text(l10n.reset),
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
