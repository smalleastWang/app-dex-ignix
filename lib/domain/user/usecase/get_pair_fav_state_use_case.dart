import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class GetPairFavStateUseCase extends UseCase<Either<Failure, bool>, String> {
  final PoolRepository _repository;

  GetPairFavStateUseCase(this._repository);

  @override
  FutureOr<Either<Failure, bool>> call({required String params}) {
    return _repository.getPairFavState(pairId: params);
  }
}
