import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:flutter/material.dart';

import '../repositories/user_repository.dart';

class SaveNewThemeUseCase extends UseCase<void, ThemeMode> {
  final UserRepository _repository;

  SaveNewThemeUseCase(this._repository);

  @override
  FutureOr<void> call({required ThemeMode params}) {
    return _repository.saveNewTheme(params.index);
  }
}
