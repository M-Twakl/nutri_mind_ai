import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static const String themePrefKey = 'theme_mode';

  final SharedPreferences _prefs;

  ThemeCubit(this._prefs) : super(_loadSavedTheme(_prefs));

  static ThemeMode _loadSavedTheme(SharedPreferences prefs) {
    final saved = prefs.getString(themePrefKey);
    if (saved == 'light') return ThemeMode.light;
    if (saved == 'dark') return ThemeMode.dark;
    return ThemeMode.dark;
  }

  Future<void> toggleTheme(bool isLight) async {
    final nextMode = isLight ? ThemeMode.light : ThemeMode.dark;
    await _prefs.setString(themePrefKey, isLight ? 'light' : 'dark');
    emit(nextMode);
  }
}
