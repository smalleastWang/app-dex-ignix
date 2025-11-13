import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class ClickSearchPairUseCase implements UseCase<Either<Failure, void>, String> {
  final PoolRepository repository;

  ClickSearchPairUseCase(this.repository);

  @override
  FutureOr<Either<Failure, void>> call({required String params}) async => repository.clickSearchOfPair(params);
}
