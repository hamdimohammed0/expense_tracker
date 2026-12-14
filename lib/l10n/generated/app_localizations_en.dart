// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Expense Tracker';

  @override
  String get home => 'Home';

  @override
  String get statistics => 'Statistics';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get addExpense => 'Add Expense';

  @override
  String get editExpense => 'Edit Expense';

  @override
  String get deleteExpense => 'Delete Expense';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get search => 'Search';

  @override
  String get totalExpenses => 'Total Expenses';

  @override
  String get averageExpense => 'Average';

  @override
  String get highestExpense => 'Highest';

  @override
  String get lowestExpense => 'Lowest';

  @override
  String get confirmDelete => 'Confirm Deletion';

  @override
  String get deleteExpenseConfirmation => 'Do you want to delete this expense?';

  @override
  String get delete => 'Delete';

  @override
  String get confirm => 'Confirm';

  @override
  String get selectDateRange => 'Select Date Range';

  @override
  String get unexpectedError => 'An unexpected error occurred';

  @override
  String get retry => 'Retry';

  @override
  String get all => 'All';

  @override
  String get food => 'Food';

  @override
  String get transportation => 'Transportation';

  @override
  String get shopping => 'Shopping';

  @override
  String get bills => 'Bills';

  @override
  String get entertainment => 'Entertainment';

  @override
  String get general => 'General';

  @override
  String get allTime => 'All Time';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get thisWeek => 'This Week';

  @override
  String get thisMonth => 'This Month';

  @override
  String get customRange => 'Custom Range';

  @override
  String get filteredResults => 'Filtered Results';

  @override
  String get recentExpenses => 'Recent Expenses';

  @override
  String get sortExpenses => 'Sort Expenses';

  @override
  String get newestFirst => 'Newest First';

  @override
  String get oldestFirst => 'Oldest First';

  @override
  String get highestAmount => 'Highest Amount';

  @override
  String get lowestAmount => 'Lowest Amount';

  @override
  String get reset => 'Reset';

  @override
  String get resetFilters => 'Reset Filters';

  @override
  String get noMatchingExpenses => 'No expenses match the filters';

  @override
  String get noExpensesYet => 'No expenses yet';

  @override
  String get searchExpenseHint => 'Search expenses...';

  @override
  String get displayedTotalExpenses => 'Total  Expenses';

  @override
  String displayedExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expenses displayed',
      one: '1 expense displayed',
      zero: 'No expenses displayed',
    );
    return '$_temp0';
  }

  @override
  String get title => 'Title';

  @override
  String get enterTitle => 'Please enter a title';

  @override
  String get amount => 'Amount';

  @override
  String get enterAmount => 'Please enter an amount';

  @override
  String get invalidAmount => 'Please enter a valid amount greater than 0';

  @override
  String get category => 'Category';

  @override
  String get date => 'Date';

  @override
  String get optionalNote => 'Note (Optional)';

  @override
  String get saving => 'Saving...';

  @override
  String get saveExpense => 'Save Expense';

  @override
  String get selectDate => 'Select Date';

  @override
  String get loadExpensesFailed => 'Failed to load expenses';

  @override
  String get addExpenseFailed => 'Failed to add expense';

  @override
  String get updateExpenseFailed => 'Failed to update expense';

  @override
  String get deleteExpenseFailed => 'Failed to delete expense';

  @override
  String get count => 'Count';

  @override
  String get byCategory => 'By Category';

  @override
  String get noStatisticsData => 'No data available for statistics';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get darkMode => 'Dark Mode';
}
