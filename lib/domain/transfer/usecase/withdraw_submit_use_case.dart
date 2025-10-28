import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/transfer/repositories/transfer_repository.dart';
import 'package:Surf/domain/transfer/req/withdraw_submit_req.dart';
import 'package:dartz/dartz.dart';

class WithdrawSubmitUseCase implements UseCase<Either<Failure, void>, WithdrawSubmitReq> {
  final TransferRepository repository;

  WithdrawSubmitUseCase(this.repository);

  @override
  FutureOr<Either<Failure, void>> call({required WithdrawSubmitReq params}) =>
      repository.withdrawSubmit(withdrawSubmitReq: params);
}
