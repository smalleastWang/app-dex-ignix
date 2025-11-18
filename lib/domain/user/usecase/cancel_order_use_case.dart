import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class CancelOrderUseCaseParams {
  final String pairId;
  final String orderId;
  final int poolId;

  CancelOrderUseCaseParams({required this.pairId, required this.orderId, required this.poolId});
}

class CancelOrderUseCase extends UseCase<Either<Failure, dynamic>, CancelOrderUseCaseParams> {
  final UserRepository _repository;

  CancelOrderUseCase(this._repository);

  @override
  FutureOr<Either<Failure, dynamic>> call({required CancelOrderUseCaseParams params}) {
    return _repository.cancelOrder(
      pairId: params.pairId,
      orderId: params.orderId,
      poolId: params.poolId,
    );
  }
}
