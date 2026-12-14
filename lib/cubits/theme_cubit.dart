import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.light) {
    loadTheme();
  }

   static const String _themeKey = 'dark_mode';

  Future<void> loadTheme() async {
    final pref = await SharedPreferences.getInstance();
    final isDark = pref.getBool(_themeKey) ?? false;

    emit(isDark ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> toggleTheme() async {
    final isDark = state == ThemeMode.dark;
    emit(isDark ? ThemeMode.light : ThemeMode.dark);

    final pref = await SharedPreferences.getInstance();
    await pref.setBool(_themeKey, !isDark);
  }
}
