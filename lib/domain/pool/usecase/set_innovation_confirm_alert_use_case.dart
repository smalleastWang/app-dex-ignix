import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';

class SetInnovationConfirmAlertUseCase implements UseCase<void, bool> {
  final PoolRepository repository;

  SetInnovationConfirmAlertUseCase(this.repository);

  @override
  FutureOr<void> call({required bool params}) async => repository.setInnovationConfirmAlert(params);
}
