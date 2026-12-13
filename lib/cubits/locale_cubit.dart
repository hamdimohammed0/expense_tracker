import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleCubit extends Cubit<Locale?> {
  LocaleCubit() : super(null) {
    loadLocale();
  }

  static const String _localeKey = 'app_locale';

  Future<void> loadLocale() async {
    final prefs = await SharedPreferences.getInstance();

    final savedLanguage = prefs.getString(_localeKey);

    if (savedLanguage != null) {
      emit(Locale(savedLanguage));
      return;
    }

    final deviceLanguage =
        WidgetsBinding.instance.platformDispatcher.locale.languageCode;

    final supportedLanguage = deviceLanguage == 'ar' ? 'ar' : 'en';

    emit(Locale(supportedLanguage));
  }

  Future<void> changeLocale(String languageCode) async {
    if (languageCode != 'ar' && languageCode != 'en') {
      return;
    }

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_localeKey, languageCode);

    emit(Locale(languageCode));
  }
}
