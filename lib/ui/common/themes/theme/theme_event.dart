import 'package:flutter/material.dart';

abstract class ThemeEvent {}

class ThemeInitial extends ThemeEvent {}

class ThemeChanged extends ThemeEvent {
  final ThemeMode themeMode;

  ThemeChanged(this.themeMode);
}

class SetLightTheme extends ThemeEvent {}

class SetDarkTheme extends ThemeEvent {}

class SetSystemTheme extends ThemeEvent {}

class AutoSetBrightness extends ThemeEvent {
  final Brightness brightness;

  AutoSetBrightness(this.brightness);
}
