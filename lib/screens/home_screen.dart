import 'package:expense_tracker/cubits/theme_cubit.dart';
import 'package:expense_tracker/l10n/generated/app_localizations.dart';
import 'package:expense_tracker/screens/add_expense_screen.dart';
import 'package:expense_tracker/widgets/home/expense_category_filter.dart';
import 'package:expense_tracker/widgets/home/expense_date_filter.dart';
import 'package:expense_tracker/widgets/home/expense_empty_state.dart';
import 'package:expense_tracker/widgets/home/expense_list_header.dart';
import 'package:expense_tracker/widgets/home/expense_list_section.dart';
import 'package:expense_tracker/widgets/home/expense_search_field.dart';
import 'package:expense_tracker/widgets/home/expense_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expense_tracker/core/category_info.dart';
import 'package:expense_tracker/cubits/expense_cubit.dart';
import 'package:expense_tracker/cubits/expense_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<bool?> _showDeleteConfirmation(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.confirmDelete),
        content: Text(l10n.deleteExpenseConfirmation),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _onClearSearch() {
    _searchController.clear();
    context.read<ExpenseCubit>().clearSearch();
  }

  Future<void> _selectCustomDateRange(
    BuildContext context,
    DateTimeRange? currentRange,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final pickedRange = await showDateRangePicker(
      context: context,
      initialDateRange: currentRange,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: l10n.selectDateRange,
      cancelText: l10n.cancel,
      confirmText: l10n.confirm,
    );

    if (pickedRange != null && context.mounted) {
      context.read<ExpenseCubit>().setDateFilter(
        DateFilterOption.customRange,
        customRange: pickedRange,
      );
    }
  }

  void _resetFilters() {
    _searchController.clear();
    context.read<ExpenseCubit>().resetAll();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle), centerTitle: true ,
        actions: [
          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeModel) {
              final isDark = themeModel == ThemeMode.dark;
              return IconButton(
                onPressed: () {
                  context.read<ThemeCubit>().toggleTheme();
                },
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                tooltip: isDark ? l10n.lightMode : l10n.darkMode,
              );
            },
          ),
        ],
        ),

      body: BlocConsumer<ExpenseCubit, ExpenseState>(
        listener: (context, state) {
          if (state is ExpenseOperationError &&
              state.operation == ExpenseOperationType.delete) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(l10n.deleteExpenseFailed),
                  backgroundColor: Colors.red,
                ),
              );
          }
        },
        builder: (context, state) {
          final displayState = state is ExpenseOperationError
              ? state.previousState
              : state;
          if (displayState is ExpenseInitial ||
              displayState is ExpenseLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (displayState is ExpenseSuccess) {
            final successState = displayState;
            final categoryOptions = ['الكل', ...CategoryInfo.allCategoryNames];

            final totalAmount = successState.expenses.fold<double>(
              0.0,
              (sum, item) => sum + item.amount,
            );
            final expenseCount = successState.expenses.length;
            return Column(
              children: [
                // 1. Dashboard Summary Card
                ExpenseSummaryCard(
                  totalAmount: totalAmount,
                  expenseCount: expenseCount,
                ),

                // 2. Search Bar Widget
                ExpenseSearchField(
                  controller: _searchController,
                  onChanged: (value) {
                    context.read<ExpenseCubit>().searchExpenses(value);
                  },
                  onClear: _onClearSearch,
                ),

                // 3. Category Filter Chips (Horizontal Scroll)
                ExpenseCategoryFilter(
                  categories: categoryOptions,
                  selectedCategory: successState.selectedCategory,
                  onCategorySelected: (category) {
                    context.read<ExpenseCubit>().setCategoryFilter(category);
                  },
                ),

                // 4. Date Filter Chips (Horizontal Scroll)
                ExpenseDateFilter(
                  selectedOption: successState.dateFilter,
                  customDateRange: successState.customDateRange,
                  onFilterSelected: (option) {
                    context.read<ExpenseCubit>().setDateFilter(option);
                  },
                  onCustomRangeSelected: () {
                    _selectCustomDateRange(
                      context,
                      successState.customDateRange,
                    );
                  },
                ),

                // 5. Header & Sorting Actions
                ExpenseListHeader(
                  hasActiveFilters: successState.hasActiveFilters,
                  sortOption: successState.sortOption,
                  onSortSelected: (option) {
                    context.read<ExpenseCubit>().setSortOption(option);
                  },
                  onResetFilters: _resetFilters,
                ),

                // 6. Expense Items List or Empty States
                Expanded(
                  child: successState.expenses.isEmpty
                      ? ExpenseEmptyState(
                          hasActiveFilters: successState.hasActiveFilters,
                          onResetFilters: _resetFilters,
                          onAddExpense: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AddExpenseScreen(),
                              ),
                            );
                          },
                        )
                      : ExpenseListSection(
                          expenses: successState.expenses,
                          onConfirmDelete: () =>
                              _showDeleteConfirmation(context),
                          onExpenseTap: (expense) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    AddExpenseScreen(expense: expense),
                              ),
                            );
                          },
                          onDelete: (expense) {
                            if (expense.id != null) {
                              context.read<ExpenseCubit>().deleteExpense(
                                expense.id!,
                              );
                            }
                          },
                        ),
                ),
              ],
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
          return SizedBox(child: Center(child: Text(l10n.unexpectedError)));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddExpenseScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
