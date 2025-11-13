import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/transfer/entities/public_coin_item.dart';
import 'package:iginx/domain/transfer/repositories/transfer_repository.dart';
import 'package:iginx/domain/transfer/req/transfer_action_type.dart';
import 'package:dartz/dartz.dart';

class GetPublicCoinListUseCase implements UseCase<Either<Failure, List<PublicCoinItem>>, TransferActionType> {
  final TransferRepository repository;

  GetPublicCoinListUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<PublicCoinItem>>> call({required TransferActionType params}) =>
      repository.getPublicCoinList(action: params);
}
