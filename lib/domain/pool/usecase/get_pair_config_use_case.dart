import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/pool/entities/pair_config.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class GetPairConfigUseCase extends UseCase<Either<Failure, PairConfig>, String> {
  final PoolRepository _repository;

  GetPairConfigUseCase(this._repository);

  @override
  FutureOr<Either<Failure, PairConfig>> call({required String params}) {
    return _repository.getPairConfig(params);
  }
}
