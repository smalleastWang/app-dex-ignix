import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/settings/repositories/settings_repository.dart';
import 'package:flutter/material.dart';

class SetThemeUseCase implements UseCase<void, ThemeMode> {
  final SettingsRepository repository;

  SetThemeUseCase(this.repository);

  @override
  FutureOr<void> call({required ThemeMode params}) => repository.setTheme(themeModel: params);
}
