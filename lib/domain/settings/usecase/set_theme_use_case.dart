import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/settings/repositories/settings_repository.dart';
import 'package:flutter/material.dart';

class SetThemeUseCase implements UseCase<void, ThemeMode> {
  final SettingsRepository repository;

  SetThemeUseCase(this.repository);

  @override
  FutureOr<void> call({required ThemeMode params}) => repository.setTheme(themeModel: params);
}
