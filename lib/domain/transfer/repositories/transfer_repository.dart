import 'dart:async';

import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/transfer/entities/coin_chain_item.dart';
import 'package:ignix/domain/transfer/entities/deposit_wallet_item.dart';
import 'package:ignix/domain/transfer/entities/public_coin_item.dart';
import 'package:ignix/domain/transfer/entities/withdraw_data.dart';
import 'package:ignix/domain/transfer/req/deposit_submit_req.dart';
import 'package:ignix/domain/transfer/req/transfer_action_type.dart';
import 'package:ignix/domain/transfer/req/transfer_req.dart';
import 'package:ignix/domain/transfer/req/withdraw_submit_req.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:dartz/dartz.dart';

abstract class TransferRepository {
  /// 充值提现代币列表(coin list)
  Future<Either<Failure, List<PublicCoinItem>>> getPublicCoinList({
    required TransferActionType action,
  });

  /// 代币链列表(coin chain list)
  /// @param action 1 = 充值, 2 = 转账
  /// @param coinCode 代币Code
  /// @return
  Future<Either<Failure, List<CoinChainItem>>> getCoinChainList({
    required TransferActionType action,
    required String coinCode,
  });

  ///  生产收款二维码
  /// 获取用户钱包(get wallet list)
  Future<Either<Failure, ListResponse<DepositWalletItem>>> depositSubmit({
    required DepositSubmitReq depositSubmitReq,
  });

  /// 仓位列表(position list)
  Future<Either<Failure, ListResponse<PositionItem>>> getAccountPositionList();

  /// 提现参数(withdrawal parameters)
  /// @param tokenSymbol 币种的coincode
  /// @return
  Future<Either<Failure, WithdrawData>> getWithdrawParam({
    required String tokenSymbol,
  });

  /// 申请提现 (apply for withdrawal)
  /// @param tokenSymbol 币种的coincode
  /// @return
  Future<Either<Failure, void>> withdrawSubmit({
    required WithdrawSubmitReq withdrawSubmitReq,
  });

  /// 资产转账
  Future<Either<Failure, void>> withdrawOfInternalSubmit({
    required TransferReq transferReq,
  });
}
