import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  static const String _themeKey = 'app_theme_mode';
  static const String _localeKey = 'app_locale_code';

  final SharedPreferences _prefs;

  SettingsCubit(this._prefs) : super(const SettingsState()) {
    _hydrate();
  }

  void _hydrate() {
    final themeString = _prefs.getString(_themeKey);
    final localeCode = _prefs.getString(_localeKey);

    ThemeMode themeMode = ThemeMode.light;
    if (themeString == 'dark') themeMode = ThemeMode.dark;
    if (themeString == 'system') themeMode = ThemeMode.system;

    Locale locale = const Locale('en');
    if (localeCode == 'es') locale = const Locale('es');

    emit(state.copyWith(themeMode: themeMode, locale: locale));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state.copyWith(themeMode: mode));
    final value = mode == ThemeMode.dark
        ? 'dark'
        : mode == ThemeMode.system
        ? 'system'
        : 'light';
    await _prefs.setString(_themeKey, value);
  }

  Future<void> setLocale(Locale locale) async {
    emit(state.copyWith(locale: locale));
    await _prefs.setString(_localeKey, locale.languageCode);
  }
}
