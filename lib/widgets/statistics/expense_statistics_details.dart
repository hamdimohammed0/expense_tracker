import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense_statistics.dart';

class ExpenseStatisticsDetails extends StatelessWidget {
  final ExpenseStatistics statistics;

  const ExpenseStatisticsDetails({super.key, required this.statistics});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: Card(
            elevation: 1,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Text('المتوسط', style: theme.textTheme.bodySmall),
                  const SizedBox(height: 4),
                  Text(
                    '\$${statistics.average.toStringAsFixed(2)}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Card(
            elevation: 1,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Text('الأعلى', style: theme.textTheme.bodySmall),
                  const SizedBox(height: 4),
                  Text(
                    '\$${statistics.highest.toStringAsFixed(2)}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Card(
            elevation: 1,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Text('الأقل', style: theme.textTheme.bodySmall),
                  const SizedBox(height: 4),
                  Text(
                    '\$${statistics.lowest.toStringAsFixed(2)}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
