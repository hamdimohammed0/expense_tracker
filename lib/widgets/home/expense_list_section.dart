import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense_model.dart';
import 'package:expense_tracker/widgets/expense_card.dart';

class ExpenseListSection extends StatelessWidget {
  final List<ExpenseModel> expenses;
  final Future<bool?> Function() onConfirmDelete;
  final ValueChanged<ExpenseModel> onExpenseTap;
  final ValueChanged<ExpenseModel> onDelete;

  const ExpenseListSection({
    super.key,
    required this.expenses,
    required this.onConfirmDelete,
    required this.onExpenseTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final expense = expenses[index];

        return Dismissible(
          key: ValueKey(expense.id ?? index),
          direction: DismissDirection.endToStart,
          confirmDismiss: (direction) async {
            return await onConfirmDelete();
          },
          onDismissed: (direction) {
            onDelete(expense);
          },
          background: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          child: ExpenseCard(
            expense: expense,
            onTap: () {
              onExpenseTap(expense);
            },
            onDelete: () async {
              final confirmed = await onConfirmDelete();

              if (confirmed == true) {
                onDelete(expense);
              }
            },
          ),
        );
      },
    );
  }
}
