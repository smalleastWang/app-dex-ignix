import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:flutter/material.dart';

class GetThemeUseCase extends UseCase<ThemeMode, void> {
  final UserRepository _repository;

  GetThemeUseCase(this._repository);

  @override
  FutureOr<ThemeMode> call({required void params}) {
    return _repository.getThemeMode().then((value) => ThemeMode.values[value ?? ThemeMode.system.index]);
  }
}
