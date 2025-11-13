import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';

class GetInnovationConfirmAlertUseCase implements UseCase<bool, void> {
  final PoolRepository repository;

  GetInnovationConfirmAlertUseCase(this.repository);

  @override
  FutureOr<bool> call({required void params}) async => repository.getInnovationConfirmAlert();
}
