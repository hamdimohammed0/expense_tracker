import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense_statistics.dart';
import 'package:expense_tracker/widgets/statistics/expense_category_statistics_item.dart';

class ExpenseCategoryStatistics extends StatelessWidget {
  final ExpenseStatistics statistics;

  const ExpenseCategoryStatistics({super.key, required this.statistics});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 12.0),
          child: Text(
            'حسب التصنيف (By Category)',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: statistics.categoryStatistics.length,
          itemBuilder: (context, index) {
            final categoryStatistics = statistics.categoryStatistics[index];

            return ExpenseCategoryStatisticsItem(
              categoryStatistics: categoryStatistics,
            );
          },
        ),
      ],
    );
  }
}
