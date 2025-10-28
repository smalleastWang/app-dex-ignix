import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/settings/repositories/settings_repository.dart';

class GetPositionStatusUseCase implements UseCase<bool, void> {
  final SettingsRepository repository;

  GetPositionStatusUseCase(this.repository);

  @override
  FutureOr<bool> call({required void params}) => repository.getPositionStatus();
}
