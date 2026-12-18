import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/settings/settings_storage.dart';

class SettingsState {
  final ThemeMode themeMode;
  final Locale locale;
  const SettingsState({required this.themeMode, required this.locale});
  SettingsState copyWith({ThemeMode? themeMode, Locale? locale}) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
    );
  }
}

class SettingsCubit extends Cubit<SettingsState> {
  final SettingsStorage _storage;
  SettingsCubit({
    required SettingsStorage storage,
    required String initialTheme,
    required String initialLanguage,
  })  : _storage = storage,
        super(SettingsState(
          themeMode: initialTheme == 'dark' ? ThemeMode.dark : ThemeMode.light,
          locale: Locale(initialLanguage),
        ));

  void toggleTheme() async {
    final newMode =
        state.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(state.copyWith(themeMode: newMode));
    await _storage.saveTheme(newMode == ThemeMode.dark ? 'dark' : 'light');
  }

  void toggleLanguage() async {
    final newLocale = state.locale.languageCode == 'ru'
        ? const Locale('en')
        : const Locale('ru');
    emit(state.copyWith(locale: newLocale));
    await _storage.saveLanguage(newLocale.languageCode);
  }
}
