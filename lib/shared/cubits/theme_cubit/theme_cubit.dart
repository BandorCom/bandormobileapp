import 'package:bandar_motor/shared/cubits/theme_cubit/theme_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(LightThemeState());

  onChangeTheme(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('theme', value);
    if (value) {
      emit(DarkThemeState());
    } else {
      emit(LightThemeState());
    }
  }

  onLoadDataTheme(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (prefs.getBool('theme') == null) {
      emit(LightThemeState());
    } else {
      if (prefs.getBool('theme')!) {
        emit(DarkThemeState());
      } else {
        emit(LightThemeState());
      }
    }
  }
}
