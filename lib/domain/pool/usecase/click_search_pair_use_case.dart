import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class ClickSearchPairUseCase implements UseCase<Either<Failure, void>, String> {
  final PoolRepository repository;

  ClickSearchPairUseCase(this.repository);

  @override
  FutureOr<Either<Failure, void>> call({required String params}) async => repository.clickSearchOfPair(params);
}
