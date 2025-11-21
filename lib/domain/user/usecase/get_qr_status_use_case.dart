import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/user/entities/qr_status_resp.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetQrstatusUseCase extends UseCase<Either<Failure, QrStatusResp>, String> {
  final UserRepository _repository;

  GetQrstatusUseCase(this._repository);

  @override
  FutureOr<Either<Failure, QrStatusResp>> call({required String params}) {
    return _repository.getQrstatus(params);
  }
}
