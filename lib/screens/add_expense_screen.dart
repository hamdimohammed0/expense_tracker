import 'package:expense_tracker/widgets/expense_form_fields.dart';
import 'package:expense_tracker/widgets/save_expense_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/cubits/expense_cubit.dart';
import 'package:expense_tracker/models/expense_model.dart';
import 'package:expense_tracker/l10n/generated/app_localizations.dart';

class AddExpenseScreen extends StatefulWidget {
  final ExpenseModel? expense;

  const AddExpenseScreen({super.key, this.expense});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _amountController;
  late final TextEditingController _noteController;

  late String _selectedCategory;
  late DateTime _selectedDate;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final expense = widget.expense;
    _titleController = TextEditingController(text: expense?.title ?? '');
    _amountController = TextEditingController(
      text: expense != null ? expense.amount.toString() : '',
    );
    _noteController = TextEditingController(text: expense?.note ?? '');
    _selectedCategory = expense?.category ?? 'عام';
    _selectedDate = expense?.date ?? DateTime.now();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (!mounted || pickedDate == null) return;

    setState(() {
      _selectedDate = pickedDate;
    });
  }

  Future<void> _submitData() async {
    if (_isSaving) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final amount = double.tryParse(_amountController.text.trim());
    if (amount == null || amount <= 0) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final note = _noteController.text.trim().isEmpty
        ? null
        : _noteController.text.trim();

    final cubit = context.read<ExpenseCubit>();
    bool success;

    try {
      if (widget.expense == null) {
        final newExpense = ExpenseModel(
          title: _titleController.text.trim(),
          amount: amount,
          category: _selectedCategory,
          date: _selectedDate,
          note: note,
          createdAt: DateTime.now(),
        );

        success = await cubit.addExpense(newExpense);
      } else {
        final updatedExpense = widget.expense!.copyWith(
          title: _titleController.text.trim(),
          amount: amount,
          category: _selectedCategory,
          date: _selectedDate,
          note: note,
        );
        success = await cubit.updateExpense(updatedExpense);
      }
    } catch (error) {
      success = false;
    }

    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
    } else {
      setState(() {
        _isSaving = false;
      });

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              widget.expense == null
                  ? AppLocalizations.of(context)!.addExpenseFailed
                  : AppLocalizations.of(context)!.updateExpenseFailed,
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.expense != null;
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? l10n.editExpense : l10n.addExpense),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ExpenseFormFields(
                titleController: _titleController,
                amountController: _amountController,
                noteController: _noteController,
                selectedCategory: _selectedCategory,
                selectedDate: _selectedDate,
                onCategoryChanged: (newValue) {
                  setState(() {
                    _selectedCategory = newValue;
                  });
                },
                onDateTap: _pickDate,
              ),

              const SizedBox(height: 24),
              SaveExpenseButton(
                isSaving: _isSaving,
                isEditing: isEditing,
                onPressed: _submitData,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
