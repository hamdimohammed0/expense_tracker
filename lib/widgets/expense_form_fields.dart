import 'package:expense_tracker/core/category_localization.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/core/category_info.dart';
import 'package:expense_tracker/l10n/generated/app_localizations.dart';
import 'package:intl/intl.dart';

class ExpenseFormFields extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController amountController;
  final TextEditingController noteController;

  final String selectedCategory;
  final DateTime selectedDate;

  final ValueChanged<String> onCategoryChanged;
  final VoidCallback onDateTap;

  const ExpenseFormFields({
    super.key,
    required this.titleController,
    required this.amountController,
    required this.noteController,
    required this.selectedCategory,
    required this.selectedDate,
    required this.onCategoryChanged,
    required this.onDateTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Title
        TextFormField(
          controller: titleController,
          decoration: InputDecoration(
            labelText: l10n.title,
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return l10n.enterTitle;
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Amount
        TextFormField(
          controller: amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: l10n.amount,
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return l10n.enterAmount;
            }

            final parsedAmount = double.tryParse(value.trim());

            if (parsedAmount == null || parsedAmount <= 0) {
              return l10n.invalidAmount;
            }

            return null;
          },
        ),
        const SizedBox(height: 16),

        // Category
        DropdownButtonFormField<String>(
          initialValue: selectedCategory,
          decoration: InputDecoration(
            labelText: l10n.category,
            border: OutlineInputBorder(),
          ),
          items: CategoryInfo.categories.map((item) {
            return DropdownMenuItem<String>(
              value: item.name,
              child: Row(
                children: [
                  Icon(item.icon, size: 20),
                  const SizedBox(width: 8),
                  Text(getCategoryLabel(item.name, l10n)),
                ],
              ),
            );
          }).toList(),
          onChanged: (newValue) {
            if (newValue != null) {
              onCategoryChanged(newValue);
            }
          },
        ),
        const SizedBox(height: 16),

        // Date
        InkWell(
          onTap: onDateTap,
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: l10n.date,
              border: OutlineInputBorder(),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(DateFormat.yMMMd(l10n.localeName).format(selectedDate)),
                const Icon(Icons.calendar_today),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Note
        TextFormField(
          controller: noteController,
          decoration: InputDecoration(
            labelText: l10n.optionalNote,
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
