import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/user/models/submit_update_position_tp_sl_request.dart';
import 'package:ignix/domain/user/entities/submit_update_position_tp_sl_result.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class SubmitUpdatePositionTpslUseCase
    extends UseCase<Either<Failure, SubmitUpdatePositionTpSlResult>, SubmitUpdatePositionTpSlRequest> {
  final UserRepository _repository;

  SubmitUpdatePositionTpslUseCase(this._repository);

  @override
  FutureOr<Either<Failure, SubmitUpdatePositionTpSlResult>> call({required SubmitUpdatePositionTpSlRequest params}) {
    return _repository.submitUpdatePositionTpSl(params: params);
  }
}
