import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/user/models/submit_order_request.dart';
import 'package:ignix/domain/user/entities/submit_order_result.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class SubmitOpenOrderUseCase extends UseCase<Either<Failure, SubmitOrderResult>, SubmitOpenOrderRequest> {
  final UserRepository _repository;

  SubmitOpenOrderUseCase(this._repository);

  @override
  FutureOr<Either<Failure, SubmitOrderResult>> call({required SubmitOpenOrderRequest params}) {
    return _repository.submitOpenOrder(params: params);
  }
}
