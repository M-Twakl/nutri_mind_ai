import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nutri_mind_ai/core/helpers/theme/theme_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('ThemeCubit', () {
    test('defaults to dark mode when no preference is saved', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      final cubit = ThemeCubit(prefs);
      expect(cubit.state, ThemeMode.dark);
      await cubit.close();
    });

    test('loads saved light mode preference on initialization', () async {
      SharedPreferences.setMockInitialValues({
        ThemeCubit.themePrefKey: 'light',
      });
      final prefs = await SharedPreferences.getInstance();

      final cubit = ThemeCubit(prefs);
      expect(cubit.state, ThemeMode.light);
      await cubit.close();
    });

    test('persists theme mode when toggled', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final cubit = ThemeCubit(prefs);

      await cubit.toggleTheme(true);
      expect(cubit.state, ThemeMode.light);
      expect(prefs.getString(ThemeCubit.themePrefKey), 'light');

      await cubit.toggleTheme(false);
      expect(cubit.state, ThemeMode.dark);
      expect(prefs.getString(ThemeCubit.themePrefKey), 'dark');

      await cubit.close();
    });
  });
}
