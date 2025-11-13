import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class GetPairFavStateUseCase extends UseCase<Either<Failure, bool>, String> {
  final PoolRepository _repository;

  GetPairFavStateUseCase(this._repository);

  @override
  FutureOr<Either<Failure, bool>> call({required String params}) {
    return _repository.getPairFavState(pairId: params);
  }
}
