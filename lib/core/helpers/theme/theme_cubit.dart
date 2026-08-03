import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(ThemeMode.dark);

  void toggleTheme(bool isLight) {
    emit(isLight ? ThemeMode.light : ThemeMode.dark);
  }
}