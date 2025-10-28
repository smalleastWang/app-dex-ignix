import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';

class SetInnovationConfirmAlertUseCase implements UseCase<void, bool> {
  final PoolRepository repository;

  SetInnovationConfirmAlertUseCase(this.repository);

  @override
  FutureOr<void> call({required bool params}) async => repository.setInnovationConfirmAlert(params);
}
