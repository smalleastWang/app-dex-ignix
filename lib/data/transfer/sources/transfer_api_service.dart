import 'package:gen/execute_extensions_annotations.dart';
import 'package:ignix/data/base/base_response.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/transfer/entities/trade_order_book_resp.dart';
import 'package:ignix/domain/transfer/entities/coin_chain_item.dart';
import 'package:ignix/domain/transfer/entities/deposit_wallet_item.dart';
import 'package:ignix/domain/transfer/entities/public_coin_item.dart';
import 'package:ignix/domain/transfer/entities/withdraw_data.dart';
import 'package:ignix/domain/transfer/req/deposit_submit_req.dart';
import 'package:ignix/domain/transfer/req/transfer_req.dart';
import 'package:ignix/domain/transfer/req/withdraw_submit_req.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'transfer_api_service.g.dart';

@GenerateExecuteExtensions()
@RestApi()
abstract class TransferApiService {
  factory TransferApiService(Dio dio) = _TransferApiService;

  /// 充值提现代币列表(coin list)
  /// @param action 1 = 充值, 2 = 转账
  /// @param chainId 0 目前不知道为啥传0
  /// @return
  @GET("/public/coin/list")
  Future<BaseResponse<List<PublicCoinItem>>> getPublicCoinList({
    @Query("action") required String action,
    @Query("chain_id") String chainId = "0",
  });

  /// 代币链列表(coin chain list)
  /// @param action 1 = 充值, 2 = 转账
  /// @param coinCode 代币Code
  /// @return
  @GET("/coin/chain/list")
  Future<BaseResponse<List<CoinChainItem>>> getCoinChainList({
    @Query("action") required String action,
    @Query("coin_code") required String coinCode,
  });

  ///  生产收款二维码
  /// 获取用户钱包(get wallet list)
  @POST("/account/wallet/list")
  Future<BaseResponse<ListResponse<DepositWalletItem>>> depositSubmit({
    @Body(nullToAbsent: true) required DepositSubmitReq depositSubmitReq,
  });

  /// 仓位列表(position list)
  @GET("/account/position/list")
  Future<BaseResponse<ListResponse<PositionItem>>> getAccountPositionList({
    @Query("status") String action = "Holding",
    @Query("page_num") int pageNum = 1,
    @Query("page_size") int pageSize = 20,
  });

  /// 提现参数(withdrawal parameters)
  /// @param tokenSymbol 币种的coincode
  /// @return
  @GET("/account/withdraw/param")
  Future<BaseResponse<WithdrawData>> getWithdrawParam({
    @Query("token_symbol") required String tokenSymbol,
  });

  /// 申请提现 (apply for withdrawal)
  /// @param tokenSymbol 币种的coincode
  /// @return
  @POST("/account/withdraw/submit")
  Future<BaseResponse> withdrawSubmit({
    @Body(nullToAbsent: true) required WithdrawSubmitReq withdrawSubmitReq,
  });

  /// 资产转账
  @POST("/account/assets/transfer/within/pf")
  Future<BaseResponse> withdrawOfInternalSubmit({
    @Body(nullToAbsent: true) required TransferReq transferReq,
  });

  /// 获取订单薄
  @GET("/public/trade/order/book")
  Future<BaseResponse<TradeOrderBookResp>> getTradeOrderBook({
    @Query("pair_id") required String pairId,
  });

  
}
