import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/settings/repositories/settings_repository.dart';

class SetPositionStatusUseCase implements UseCase<void, bool> {
  final SettingsRepository repository;

  SetPositionStatusUseCase(this.repository);

  @override
  FutureOr<void> call({required bool params}) => repository.setPositionStatus(isPositionStatus: params);
}
