import 'package:expense_tracker/cubits/expense_cubit.dart';
import 'package:expense_tracker/cubits/locale_cubit.dart';
import 'package:expense_tracker/cubits/theme_cubit.dart';
import 'package:expense_tracker/data/database_helper.dart';
import 'package:expense_tracker/l10n/generated/app_localizations.dart';
import 'package:expense_tracker/repositories/expense_repository.dart';
import 'package:expense_tracker/screens/main_navigation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const ExpenseTrackerApp());
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ExpenseCubit>(
          create: (context) {
            final repository = ExpenseRepository(
              dbHelper: DatabaseHelper.instance,
            );

            return ExpenseCubit(repository)..fetchExpenses();
          },
        ),
        BlocProvider<LocaleCubit>(create: (context) => LocaleCubit()),
        BlocProvider<ThemeCubit>(create: (context) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return AppView(themeMode: themeMode);
        },
      ),
    );
  }
}

class AppView extends StatelessWidget {
  final ThemeMode themeMode;
  const AppView({super.key, required this.themeMode});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale?>(
      builder: (context, locale) {
        if (locale == null) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        return MaterialApp(
          title: 'Expense Tracker',
          debugShowCheckedModeBanner: false,

          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: Brightness.light,
            ),
          ),

          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: Brightness.dark,
            ),
          ),

          themeMode: themeMode,

          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          home: const MainNavigationScreen(),
        );
      },
    );
  }
}
