# Expense Tracker

A Flutter application for tracking and managing personal expenses using local SQLite storage.

## Overview

Expense Tracker helps users record, organize, filter, and analyze their daily expenses through a simple interface.

All expense data is stored locally on the device using SQLite.

The application supports both Arabic and English, with automatic language detection and manual language selection. It also provides Light and Dark themes with instant switching and persistent user preferences.

## Features

### Expense Management
- Add new expenses.
- Edit existing expenses.
- Delete expenses.
- View all recorded expenses.

### Search, Filtering, and Sorting
- Search expenses by title and note.
- Filter expenses by category.
- Filter expenses by date.
- Sort expenses by date and amount.

### Statistics
- View expense summaries.
- View total expenses, average, highest, and lowest expenses.
- View expense distribution by category.

### Localization
- Arabic and English language support.
- Automatic language detection based on device settings.
- Manual language selection with saved preferences.
- Automatic RTL and LTR layout direction.

### Theme Management
- Light and Dark theme support.
- Instant theme switching from the Home screen.
- Persistent theme preference using SharedPreferences.
- Restore the selected theme when the application starts.

## Technologies Used

- Flutter
- Dart
- SQLite
- sqflite
- flutter_bloc (Cubit)
- shared_preferences
- Flutter Localization
- ARB (Application Resource Bundle)
- intl
- Repository Pattern
- Material 3

## Architecture

The project follows a feature-oriented structure with separation of responsibilities.

```text
lib/
├── core/
│   ├── category_info.dart
│   └── category_localization.dart
├── cubits/
├── data/
├── docs/
├── l10n/
│   └── generated/
├── models/
├── repositories/
├── screens/
└── widgets/
    ├── home/
    └── statistics/
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- An IDE such as Android Studio or VS Code

### Installation

1. Clone the repository:

```bash
git clone https://github.com/hamdimohammed0/expense_tracker.git
```

2. Navigate to the project directory:

```bash
cd expense_tracker
```

3. Install dependencies:

```bash
flutter pub get
```

### Run the Application

```bash
flutter run
```

## Testing

Automated tests have not been implemented yet.

Manual testing has been performed to verify the main application features.

## Project Status

The application currently supports expense management, search, filtering, sorting, statistics, Arabic and English localization, and persistent Light and Dark theme switching.

All expense data is stored locally using SQLite.

Automated testing and further improvements are planned.

## Repository

[View Source Code on GitHub](https://github.com/hamdimohammed0/expense_tracker)