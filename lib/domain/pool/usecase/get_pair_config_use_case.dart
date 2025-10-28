import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/pool/entities/pair_config.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class GetPairConfigUseCase extends UseCase<Either<Failure, PairConfig>, String> {
  final PoolRepository _repository;

  GetPairConfigUseCase(this._repository);

  @override
  FutureOr<Either<Failure, PairConfig>> call({required String params}) {
    return _repository.getPairConfig(params);
  }
}
