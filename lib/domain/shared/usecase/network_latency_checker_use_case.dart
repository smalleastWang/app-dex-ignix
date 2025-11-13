import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/shared/repositories/config_repository.dart';
import 'package:dartz/dartz.dart';

class NetworkLatencyCheckerUseCase extends UseCase<Either<Failure, void>, void> {
  final ConfigRepository _configRepository;

  NetworkLatencyCheckerUseCase(this._configRepository);

  @override
  FutureOr<Either<Failure, void>> call({required void params}) async {
    return await _configRepository.ping();
  }
}
