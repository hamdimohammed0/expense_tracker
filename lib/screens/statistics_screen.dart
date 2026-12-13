import 'package:expense_tracker/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/cubits/expense_cubit.dart';
import 'package:expense_tracker/cubits/expense_state.dart';
import 'package:expense_tracker/models/expense_statistics.dart';
import 'package:expense_tracker/widgets/statistics/expense_statistics_summary.dart';
import 'package:expense_tracker/widgets/statistics/expense_statistics_details.dart';
import 'package:expense_tracker/widgets/statistics/expense_category_statistics.dart';
import 'package:expense_tracker/widgets/statistics/statistics_empty_state.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.statistics), centerTitle: true),
      body: BlocBuilder<ExpenseCubit, ExpenseState>(
        builder: (context, state) {
          final displayState = state is ExpenseOperationError
              ? state.previousState
              : state;

          if (displayState is ExpenseInitial ||
              displayState is ExpenseLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (displayState is ExpenseSuccess) {
            final successState = displayState;

            if (successState.expenses.isEmpty) {
              return const StatisticsEmptyState();
            }

            final statistics = ExpenseStatistics.fromExpenses(
              successState.expenses,
            );

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ExpenseStatisticsSummary(statistics: statistics),
                  const SizedBox(height: 12),
                  ExpenseStatisticsDetails(statistics: statistics),
                  const SizedBox(height: 24),
                  ExpenseCategoryStatistics(statistics: statistics),
                ],
              ),
            );
          } else if (displayState is ExpenseError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      l10n.loadExpensesFailed,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<ExpenseCubit>().fetchExpenses();
                      },
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
