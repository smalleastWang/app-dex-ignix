import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';

class GetInnovationConfirmAlertUseCase implements UseCase<bool, void> {
  final PoolRepository repository;

  GetInnovationConfirmAlertUseCase(this.repository);

  @override
  FutureOr<bool> call({required void params}) async => repository.getInnovationConfirmAlert();
}
