import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class GetPoolPairFavoriteListUseCase implements UseCase<Either<Failure, List<String>>, void> {
  final PoolRepository repository;

  GetPoolPairFavoriteListUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<String>>> call({required void params}) async {
    return repository.getPoolPairFavoriteList();
  }
}
