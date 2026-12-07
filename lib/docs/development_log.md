
# Development Log

## Step 01 - Project Initialization

### Objective
Initialize the Flutter project.

### Tasks Completed
- Created Flutter project.
- Installed dependencies.
- Ran Flutter analyzer.
- Successfully launched the default Flutter application.

### Testing
- flutter pub get
- flutter analyze
- flutter run

### Result
Completed successfully.

---

## Step 02 - Application Configuration

### Objective
Configure the application entry point.

### Tasks Completed
- Created ExpenseTrackerApp.
- Configured MaterialApp.
- Enabled Material 3.
- Configured Light Theme.
- Configured Dark Theme.
- Configured ThemeMode.system.
- Set MainNavigationScreen as the initial screen.

### Technical Decisions
1. Used Material 3.
2. Used Teal as the seed color.
3. Prepared Light and Dark themes.
4. Followed system theme settings.
5. Separated application configuration from navigation.

### Testing
- dart format lib/
- flutter analyze
- flutter run

### Result
Completed successfully.

## Step 03 - Git Setup

### Objective
Initialize Git version control.

### Tasks Completed
- Initialized Git repository.
- Created main branch.
- Reviewed project files.
- Prepared initial commit.

### Technical Decisions
- Used main as the primary branch.
- Used Git for version control.

### Result
Completed successfully.

## Step 04 - Data Layer Implementation

### Objective
Implement the expense data model and local SQLite data layer.

### Tasks Completed

**1. ExpenseModel**
- Created `ExpenseModel` to represent expense data.
- Implemented `fromMap()` to convert SQLite records into Dart objects.
- Implemented `toMap()` to convert Dart objects into SQLite-compatible maps.
- Implemented `copyWith()` to support immutable object updates.
- Supported nullable expense notes.

**2. DatabaseHelper**
- Implemented Singleton Pattern for database access.
- Implemented lazy database initialization.
- Created the `expenses` table.
- Implemented CRUD operations:
  - Insert expense.
  - Get all expenses.
  - Get expense by ID.
  - Update expense.
  - Delete expense.

**3. ExpenseRepository**
- Created `ExpenseRepository` to separate data access from application logic.
- Implemented dependency injection for `DatabaseHelper`.
- Implemented repository methods for all expense CRUD operations.

### Technical Decisions
- Used SQLite through the `sqflite` package.
- Used `path` to construct the database file path.
- Used ISO 8601 strings to store dates.
- Used `AUTOINCREMENT` for expense IDs.
- Applied the Repository Pattern.
- Used Dependency Injection to provide `DatabaseHelper` to `ExpenseRepository`.
- Kept database operations separate from the data model.

### Testing
- `dart format lib/` - Completed.
- `flutter analyze` - No issues found.

### Git Commit
- Commit: `405194c`
- Message: `feat: implement expense data layer`

### Result
Expense model, SQLite database helper, and expense repository implemented successfully.


## Step 05 – State Management Implementation

### Implemented
- Created ExpenseState classes to represent application states.
- Created ExpenseCubit to manage expense operations and UI state.
- Implemented fetching, adding, updating, and deleting expenses.
- Implemented search, category filtering, date filtering, and sorting.
- Added ExpenseOperationError to preserve the previous successful state when a CRUD operation fails.
- CRUD methods return bool to indicate operation success or failure.

### Technical Decisions
- Used Cubit for state management.
- Separated initial loading errors from CRUD operation errors.
- Preserved existing expense data when an operation fails.
- Used SQLite-generated IDs for new expenses.
- Avoided unnecessary loading states for quick local database operations.

---

## Step 06 – Application Screens Implementation

### Implemented
- Created MainNavigationScreen.
- Implemented HomeScreen.
- Implemented AddExpenseScreen.
- Implemented StatisticsScreen.
- Connected the application screens to ExpenseCubit.
- Added navigation between Home and Statistics using IndexedStack and NavigationBar.

### Technical Decisions
- Used BlocProvider to provide ExpenseCubit.
- Used IndexedStack to preserve screen state during navigation.
- Kept screen-specific responsibilities inside their respective screens.

---

## Step 07 – UI Refactoring and Statistics

### Implemented
- Extracted reusable UI components from AddExpenseScreen.
- Extracted HomeScreen components:
  - ExpenseSummaryCard
  - ExpenseSearchField
  - ExpenseCategoryFilter
  - ExpenseDateFilter
  - ExpenseListHeader
  - ExpenseListSection
  - ExpenseEmptyState
- Extracted StatisticsScreen components:
  - ExpenseStatisticsSummary
  - ExpenseStatisticsDetails
  - ExpenseCategoryStatistics
  - ExpenseCategoryStatisticsItem
  - StatisticsEmptyState
- Created ExpenseStatistics model.
- Implemented calculations for total, count, average, highest, lowest, and category statistics.

### Technical Decisions
- Separated UI components into independent Widgets.
- Kept statistics calculations outside the UI.
- Calculated statistics using the currently filtered expenses.
- Represented category percentages on a 0–100 scale.
- Sorted category statistics by total amount in descending order.

### Verification
- Ran dart format on the modified files.
- Ran flutter analyze successfully with no issues.
- Ran the application and manually checked the implemented screens.

### Git
- Pending commit.
