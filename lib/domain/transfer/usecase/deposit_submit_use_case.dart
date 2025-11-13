import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/list_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/transfer/entities/deposit_wallet_item.dart';
import 'package:iginx/domain/transfer/repositories/transfer_repository.dart';
import 'package:iginx/domain/transfer/req/deposit_submit_req.dart';
import 'package:dartz/dartz.dart';

class DepositSubmitUseCase implements UseCase<Either<Failure, List<DepositWalletItem>>, DepositSubmitReq> {
  final TransferRepository repository;

  DepositSubmitUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<DepositWalletItem>>> call({required DepositSubmitReq params}) async {
    Either<Failure, ListResponse<DepositWalletItem>> result = await repository.depositSubmit(depositSubmitReq: params);
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.list ?? []),
    );
  }
}
