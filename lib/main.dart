import 'package:expense_tracker/cubits/expense_cubit.dart';
import 'package:expense_tracker/data/database_helper.dart';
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
    return BlocProvider<ExpenseCubit>(
      create: (context) {
        final repository = ExpenseRepository(dbHelper: DatabaseHelper.instance);

        return ExpenseCubit(repository)..fetchExpenses();
      },
      child: MaterialApp(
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

        themeMode: ThemeMode.system,

        home: const MainNavigationScreen(),
      ),
    );
  }
}
