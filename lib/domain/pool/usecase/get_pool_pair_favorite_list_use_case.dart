import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class GetPoolPairFavoriteListUseCase implements UseCase<Either<Failure, List<String>>, void> {
  final PoolRepository repository;

  GetPoolPairFavoriteListUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<String>>> call({required void params}) async {
    return repository.getPoolPairFavoriteList();
  }
}
