import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/settings/repositories/settings_repository.dart';
import 'package:flutter/material.dart';

class GetThemeUseCase implements UseCase<ThemeMode, void> {
  final SettingsRepository repository;

  GetThemeUseCase(this.repository);

  @override
  FutureOr<ThemeMode> call({required void params}) => repository.getTheme();
}
