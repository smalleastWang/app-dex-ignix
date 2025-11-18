import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/pool/entities/collateral_list_item.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class GetCollateralListUseCase extends UseCase<Either<Failure, List<CollateralListItem>>, String> {
  final PoolRepository _repository;

  GetCollateralListUseCase(this._repository);

  @override
  FutureOr<Either<Failure, List<CollateralListItem>>> call({required String params}) {
    return _repository.getCollateralList(params);
  }
}
