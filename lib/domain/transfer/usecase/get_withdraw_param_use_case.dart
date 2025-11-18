import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/transfer/entities/withdraw_data.dart';
import 'package:ignix/domain/transfer/repositories/transfer_repository.dart';
import 'package:dartz/dartz.dart';

class GetWithdrawParamUseCase implements UseCase<Either<Failure, WithdrawData>, String> {
  final TransferRepository repository;

  GetWithdrawParamUseCase(this.repository);

  @override
  FutureOr<Either<Failure, WithdrawData>> call({required String params}) =>
      repository.getWithdrawParam(tokenSymbol: params);
}
