import 'package:ignix/domain/user/usecase/get_theme_use_case.dart';
import 'package:ignix/domain/user/usecase/save_new_theme_use_case.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final GetThemeUseCase _getThemeUseCase;
  final SaveNewThemeUseCase _saveNewThemeUseCase;

  ThemeBloc(
    this._getThemeUseCase,
    this._saveNewThemeUseCase,
  ) : super(const ThemeState()) {
    on<ThemeInitial>(_onThemeInitial);
    on<ThemeChanged>(_onThemeChanged);
    on<SetLightTheme>(_onSetLightTheme);
    on<SetDarkTheme>(_onSetDarkTheme);
    on<SetSystemTheme>(_onSetSystemTheme);
    on<AutoSetBrightness>(_onAutoSetBrightness);

    add(ThemeInitial());
  }

  Future<void> _onThemeInitial(ThemeInitial event, Emitter<ThemeState> emit) async {
    final themeMode = await _getThemeUseCase.call(params: null);
    emit(state.copyWith(themeMode: themeMode, isDarkBrightness: _isDarkBrightness(themeMode)));
  }

  Future<void> _onThemeChanged(ThemeChanged event, Emitter<ThemeState> emit) async {
    await _saveNewThemeUseCase.call(params: event.themeMode);
    emit(state.copyWith(themeMode: event.themeMode, isDarkBrightness: _isDarkBrightness(event.themeMode)));
  }

  Future<void> _onSetLightTheme(SetLightTheme event, Emitter<ThemeState> emit) async {
    await _saveNewThemeUseCase.call(params: ThemeMode.light);
    emit(state.copyWith(themeMode: ThemeMode.light, isDarkBrightness: _isDarkBrightness(ThemeMode.light)));
  }

  Future<void> _onSetDarkTheme(SetDarkTheme event, Emitter<ThemeState> emit) async {
    await _saveNewThemeUseCase.call(params: ThemeMode.dark);
    emit(state.copyWith(themeMode: ThemeMode.dark, isDarkBrightness: _isDarkBrightness(ThemeMode.dark)));
  }

  Future<void> _onSetSystemTheme(SetSystemTheme event, Emitter<ThemeState> emit) async {
    await _saveNewThemeUseCase.call(params: ThemeMode.system);
    emit(state.copyWith(themeMode: ThemeMode.system, isDarkBrightness: _isDarkBrightness(ThemeMode.system)));
  }

  Future<void> _onAutoSetBrightness(AutoSetBrightness event, Emitter<ThemeState> emit) async {
    emit(state.copyWith(isDarkBrightness: _isDarkBrightness(state.themeMode)));
  }

  bool _isDarkBrightness(ThemeMode themeMode) {
    if (themeMode == ThemeMode.system) {
      final brightness = WidgetsBinding.instance.platformDispatcher.platformBrightness;
      return brightness == Brightness.dark;
    } else {
      return themeMode == ThemeMode.dark;
    }
  }
}
