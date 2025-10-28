import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/pool/entities/pair_list_item.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class GetPairListUseCase extends UseCase<Either<Failure, List<PairListItem>>, void> {
  final PoolRepository _repository;

  GetPairListUseCase(this._repository);

  @override
  FutureOr<Either<Failure, List<PairListItem>>> call({required void params}) {
    return _repository.getPairList();
  }
}
