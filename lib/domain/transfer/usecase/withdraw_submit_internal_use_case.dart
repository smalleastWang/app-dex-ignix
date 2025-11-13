import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/transfer/repositories/transfer_repository.dart';
import 'package:iginx/domain/transfer/req/transfer_req.dart';
import 'package:dartz/dartz.dart';

class WithdrawSubmitInternalUseCase implements UseCase<Either<Failure, void>, TransferReq> {
  final TransferRepository repository;

  WithdrawSubmitInternalUseCase(this.repository);

  @override
  FutureOr<Either<Failure, void>> call({required TransferReq params}) =>
      repository.withdrawOfInternalSubmit(transferReq: params);
}
