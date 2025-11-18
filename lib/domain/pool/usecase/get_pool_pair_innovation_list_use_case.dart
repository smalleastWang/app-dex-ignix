import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class GetPoolPairInnovationListUseCase implements UseCase<Either<Failure, List<PairListItem>>, void> {
  final PoolRepository repository;

  GetPoolPairInnovationListUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<PairListItem>>> call({required void params}) async =>
      repository.getPoolPairList(pairType: 0, pairTag: 2);
}
