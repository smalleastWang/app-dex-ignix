import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class ClickSearchPairUseCase implements UseCase<Either<Failure, void>, String> {
  final PoolRepository repository;

  ClickSearchPairUseCase(this.repository);

  @override
  FutureOr<Either<Failure, void>> call({required String params}) async => repository.clickSearchOfPair(params);
}
