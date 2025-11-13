import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/data/user/models/submit_update_position_collateral_request.dart';
import 'package:iginx/domain/user/entities/submit_update_position_collateral_result.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class SubmitUpdatePositionCollateralUseCase
    extends UseCase<Either<Failure, SubmitUpdatePositionCollateralResult>, SubmitUpdatePositionCollateralRequest> {
  final UserRepository _repository;

  SubmitUpdatePositionCollateralUseCase(this._repository);

  @override
  FutureOr<Either<Failure, SubmitUpdatePositionCollateralResult>> call({
    required SubmitUpdatePositionCollateralRequest params,
  }) {
    return _repository.submitUpdatePositionCollateral(params: params);
  }
}
