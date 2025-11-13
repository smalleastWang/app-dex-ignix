import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/data/user/models/submit_order_request.dart';
import 'package:iginx/domain/user/entities/submit_order_result.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class SubmitLimitPriceCloseOrderUseCase
    extends UseCase<Either<Failure, SubmitOrderResult>, SubmitLimitPriceCloseOrderRequest> {
  final UserRepository _repository;

  SubmitLimitPriceCloseOrderUseCase(this._repository);

  @override
  FutureOr<Either<Failure, SubmitOrderResult>> call({required SubmitLimitPriceCloseOrderRequest params}) {
    return _repository.submitLimitPriceCloseOrder(params: params);
  }
}
