import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/data/user/models/submit_order_request.dart';
import 'package:Surf/domain/user/entities/submit_order_result.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';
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
