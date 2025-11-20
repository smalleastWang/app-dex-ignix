import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/transfer/entities/coin_chain_item.dart';
import 'package:ignix/domain/transfer/repositories/transfer_repository.dart';
import 'package:ignix/domain/transfer/req/transfer_action_type.dart';
import 'package:dartz/dartz.dart';

class CoinChainParams {
  ///
  final TransferActionType action;

  /// 代币Code
  final String coinCode;

  CoinChainParams({required this.action, required this.coinCode});
}

class GetCoinChainListUseCase implements UseCase<Either<Failure, List<CoinChainItem>>, CoinChainParams> {
  final TransferRepository repository;

  GetCoinChainListUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<CoinChainItem>>> call({required CoinChainParams params}) {
    return repository.getCoinChainList(action: params.action, coinCode: params.coinCode);
  }
}
