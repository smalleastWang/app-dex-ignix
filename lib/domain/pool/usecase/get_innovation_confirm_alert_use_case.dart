import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';

class GetInnovationConfirmAlertUseCase implements UseCase<bool, void> {
  final PoolRepository repository;

  GetInnovationConfirmAlertUseCase(this.repository);

  @override
  FutureOr<bool> call({required void params}) async => repository.getInnovationConfirmAlert();
}
