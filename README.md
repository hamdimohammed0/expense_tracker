
# Expense Tracker

A Flutter application for tracking and managing personal expenses using local SQLite storage.

## Overview

Expense Tracker helps users record, organize, filter, and analyze their daily expenses through a simple interface.

All expense data is stored locally on the device using SQLite.

## Features

- Add new expenses.
- Edit existing expenses.
- Delete expenses.
- View all recorded expenses.
- Search expenses by title and note.
- Filter expenses by category.
- Filter expenses by date.
- Sort expenses by date and amount.
- View expense summaries.
- View statistics for total expenses, average, highest, and lowest expenses.
- View expense distribution by category.
- Light and Dark themes.
- System theme support.

## Technologies Used

- Flutter
- Dart
- SQLite
- sqflite
- flutter_bloc (Cubit)
- Repository Pattern
- Material 3

## Architecture

The project follows a feature-oriented structure with separation of responsibilities.

```text
lib/
├── core/
├── cubits/
├── data/
├── docs/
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
git clone <repository-url>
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

## Project Status

The application currently supports expense management, filtering, sorting, and statistics using local SQLite storage.

Further development and testing are planned.
