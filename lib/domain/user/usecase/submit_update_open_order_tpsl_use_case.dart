import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/data/user/models/submit_update_open_order_tp_sl_request.dart';
import 'package:iginx/domain/user/entities/submit_update_open_order_tp_sl_result.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class SubmitUpdateOpenOrderTpslUseCase
    extends UseCase<Either<Failure, SubmitUpdateOpenOrderTpSlResult>, SubmitUpdateOpenOrderTpSlRequest> {
  final UserRepository _repository;

  SubmitUpdateOpenOrderTpslUseCase(this._repository);

  @override
  FutureOr<Either<Failure, SubmitUpdateOpenOrderTpSlResult>> call({required SubmitUpdateOpenOrderTpSlRequest params}) {
    return _repository.submitUpdateOpenOrderTpSl(params: params);
  }
}
