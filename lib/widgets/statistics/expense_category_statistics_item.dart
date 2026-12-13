import 'package:expense_tracker/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/core/category_info.dart';
import 'package:expense_tracker/models/expense_statistics.dart';

class ExpenseCategoryStatisticsItem extends StatelessWidget {
  final CategoryExpenseStatistics categoryStatistics;

  const ExpenseCategoryStatisticsItem({
    super.key,
    required this.categoryStatistics,
  });

  String _getCategoryLabel(String category, AppLocalizations l10n) {
    switch (category) {
      case 'طعام':
        return l10n.food;
      case 'مواصلات':
        return l10n.transportation;
      case 'تسوق':
        return l10n.shopping;
      case 'فواتير':
        return l10n.bills;
      case 'ترفيه':
        return l10n.entertainment;
      case 'عام':
        return l10n.general;
      default:
        return category;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(
                    CategoryInfo.getIcon(categoryStatistics.category),
                    size: 20,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _getCategoryLabel(categoryStatistics.category, l10n),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '\$${categoryStatistics.totalAmount.toStringAsFixed(2)}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: categoryStatistics.percentage / 100,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${categoryStatistics.percentage.toStringAsFixed(1)}%',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.outline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
