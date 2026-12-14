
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
- Commit: `abfcf98`
- Message: `feat: implement expense management and statistics features`

---

## Step 08 – Localization Implementation

### Objective
Add Arabic and English language support to the application.

### Implemented

**1. Localization Configuration**
- Added Flutter Localization dependencies.
- Configured localization using `l10n.yaml`.
- Created Arabic and English ARB files:
  - `app_ar.arb`
  - `app_en.arb`
- Generated localization classes using `flutter gen-l10n`.

**2. Locale Management**
- Created `LocaleCubit` to manage the application locale.
- Implemented automatic language detection based on the device language.
- Used English as the fallback language for unsupported device languages.
- Implemented manual language selection.
- Used SharedPreferences to persist the selected language.

**3. Settings Screen**
- Created SettingsScreen.
- Added Arabic and English language selection.
- Connected language selection to LocaleCubit.

**4. Navigation Updates**
- Added SettingsScreen to MainNavigationScreen.
- Updated NavigationBar to include Home, Statistics, and Settings.
- Continued using IndexedStack to preserve screen states.

**5. UI Localization**
- Localized application screens and reusable UI components.
- Added Arabic and English translations for application labels, buttons, filters, categories, validation messages, and error messages.
- Added pluralization support for displayed expense counts.
- Localized date formatting.
- Supported automatic RTL and LTR layout directions.

**6. Category Localization Refactoring**
- Extracted the shared category translation function into `category_localization.dart`.
- Removed duplicated category translation functions from individual widgets.
- Kept original category values unchanged to preserve data consistency.

### Technical Decisions
- Used Flutter's official localization system.
- Used ARB files to manage translations.
- Used LocaleCubit for locale state management.
- Used SharedPreferences to persist manual language selection.
- Detected the device language when no saved language preference exists.
- Kept category storage values independent from their localized display labels.
- Separated category information from category localization logic.

### Verification
- Ran `flutter gen-l10n` successfully.
- Ran `dart format lib` successfully.
- Ran `flutter analyze` with no issues found.
- Manually tested the application and verified language switching and application functionality.

### Documentation
- Updated README.md to include localization features and technologies.

### Git Commit
- Commit: `2e9e9aa`
- Message: `feat: add Arabic and English localization`

## Step 09 – Theme Switching Implementation

### Objective
Implement theme switching to allow users to switch between Light and Dark modes.

### Implemented

**1. Theme Management**
- Created `ThemeCubit` to manage the application theme.
- Implemented theme switching between Light and Dark modes.
- Used `ThemeMode` to represent the current application theme.

**2. Theme Persistence**
- Used SharedPreferences to save the selected theme.
- Implemented theme restoration when the application starts.
- Used Light mode as the default theme when no saved preference exists.
- Added error handling for theme loading and saving operations.

**3. Application Integration**
- Registered ThemeCubit in MultiBlocProvider.
- Connected ThemeCubit state to AppView.
- Updated MaterialApp to use the current theme mode.
- Configured Light and Dark themes using Material 3 and Teal as the seed color.

**4. Theme Switching UI**
- Added a theme switching IconButton to the HomeScreen AppBar.
- Displayed the appropriate icon based on the current theme.
- Added localized tooltips for Light Mode and Dark Mode.

**5. Localization Updates**
- Added `lightMode` and `darkMode` translation keys.
- Updated both Arabic and English ARB files.

### Technical Decisions
- Used Cubit to manage theme state.
- Used ThemeMode to control the application appearance.
- Used SharedPreferences to persist the user's theme preference.
- Applied theme changes immediately through BlocBuilder.
- Kept theme management separate from locale and expense state management.

### Verification
- Ran the application and manually verified theme switching.
- Verified that the selected theme is restored after restarting the application.
- Verified that the application interface updates correctly when switching between Light and Dark modes.

### Git
- Pending commit.