import 'package:flutter/material.dart';
import 'package:expense_tracker/core/category_info.dart';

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Title
        TextFormField(
          controller: titleController,
          decoration: const InputDecoration(
            labelText: 'العنوان',
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'الرجاء إدخال العنوان';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Amount
        TextFormField(
          controller: amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'المبلغ',
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'الرجاء إدخال المبلغ';
            }

            final parsedAmount = double.tryParse(value.trim());

            if (parsedAmount == null || parsedAmount <= 0) {
              return 'الرجاء إدخال مبلغ صحيح أكبر من 0';
            }

            return null;
          },
        ),
        const SizedBox(height: 16),

        // Category
        DropdownButtonFormField<String>(
          initialValue: selectedCategory,
          decoration: const InputDecoration(
            labelText: 'التصنيف',
            border: OutlineInputBorder(),
          ),
          items: CategoryInfo.categories.map((item) {
            return DropdownMenuItem<String>(
              value: item.name,
              child: Row(
                children: [
                  Icon(item.icon, size: 20),
                  const SizedBox(width: 8),
                  Text(item.name),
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
            decoration: const InputDecoration(
              labelText: 'التاريخ',
              border: OutlineInputBorder(),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${selectedDate.year}-'
                  '${selectedDate.month.toString().padLeft(2, '0')}-'
                  '${selectedDate.day.toString().padLeft(2, '0')}',
                ),
                const Icon(Icons.calendar_today),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Note
        TextFormField(
          controller: noteController,
          decoration: const InputDecoration(
            labelText: 'ملاحظة (اختياري)',
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
