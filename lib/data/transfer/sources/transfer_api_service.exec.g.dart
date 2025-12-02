// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// ExecuteExtensionsGenerator
// **************************************************************************

// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// ExecuteExtensionsGenerator
// **************************************************************************

import 'package:dartz/dartz.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/core/utils/network_utils.dart';
import 'package:ignix/data/transfer/sources/transfer_api_service.dart';
import 'package:ignix/domain/transfer/entities/public_coin_item.dart';
import 'package:ignix/domain/transfer/entities/coin_chain_item.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/domain/transfer/entities/deposit_wallet_item.dart';
import 'package:ignix/domain/transfer/req/deposit_submit_req.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:ignix/domain/transfer/entities/withdraw_data.dart';
import 'package:ignix/domain/transfer/req/withdraw_submit_req.dart';
import 'package:ignix/domain/transfer/req/transfer_req.dart';
import 'package:ignix/data/transfer/entities/trade_order_book_resp.dart';

extension TransferApiServiceX on TransferApiService {
  Future<Either<Failure, List<PublicCoinItem>>> getPublicCoinListE(
      {required String action, String chainId = "0"}) {
    return executeRequest(
        () => getPublicCoinList(action: action, chainId: chainId));
  }

  Future<Either<Failure, List<CoinChainItem>>> getCoinChainListE(
      {required String action, required String coinCode}) {
    return executeRequest(
        () => getCoinChainList(action: action, coinCode: coinCode));
  }

  Future<Either<Failure, ListResponse<DepositWalletItem>>> depositSubmitE(
      {required DepositSubmitReq depositSubmitReq}) {
    return executeRequest(
        () => depositSubmit(depositSubmitReq: depositSubmitReq));
  }

  Future<Either<Failure, ListResponse<PositionItem>>> getAccountPositionListE(
      {String action = "Holding", int pageNum = 1, int pageSize = 20}) {
    return executeRequest(() => getAccountPositionList(
        action: action, pageNum: pageNum, pageSize: pageSize));
  }

  Future<Either<Failure, WithdrawData>> getWithdrawParamE(
      {required String tokenSymbol}) {
    return executeRequest(() => getWithdrawParam(tokenSymbol: tokenSymbol));
  }

  Future<Either<Failure, dynamic>> withdrawSubmitE(
      {required WithdrawSubmitReq withdrawSubmitReq}) {
    return executeRequest(
        () => withdrawSubmit(withdrawSubmitReq: withdrawSubmitReq));
  }

  Future<Either<Failure, dynamic>> withdrawOfInternalSubmitE(
      {required TransferReq transferReq}) {
    return executeRequest(
        () => withdrawOfInternalSubmit(transferReq: transferReq));
  }

  Future<Either<Failure, TradeOrderBookResp>> getTradeOrderBookE(
      {required String pairId}) {
    return executeRequest(() => getTradeOrderBook(pairId: pairId));
  }
}
