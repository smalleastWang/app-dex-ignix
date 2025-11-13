import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/data/user/models/submit_order_request.dart';
import 'package:iginx/domain/user/entities/submit_order_result.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class SubmitMarketPriceCloseOrderUseCase
    extends UseCase<Either<Failure, SubmitOrderResult>, SubmitMarketPriceCloseOrderRequest> {
  final UserRepository _repository;

  SubmitMarketPriceCloseOrderUseCase(this._repository);

  @override
  FutureOr<Either<Failure, SubmitOrderResult>> call({required SubmitMarketPriceCloseOrderRequest params}) {
    return _repository.submitMarketPriceCloseOrder(params: params);
  }
}
