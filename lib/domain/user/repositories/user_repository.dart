import 'dart:async';

import 'package:ignix/data/base/base_list_response.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/user/models/apply_for_login_request.dart';
import 'package:ignix/data/user/models/login_request.dart';
import 'package:ignix/data/user/models/set_referral_code_request.dart';
import 'package:ignix/data/user/models/submit_order_request.dart';
import 'package:ignix/data/user/models/submit_update_open_order_tp_sl_request.dart';
import 'package:ignix/data/user/models/submit_update_position_collateral_request.dart';
import 'package:ignix/data/user/models/submit_update_position_tp_sl_request.dart';
import 'package:ignix/domain/user/entities/account_info.dart';
import 'package:ignix/domain/user/entities/apply_for_login_resp.dart';
import 'package:ignix/domain/user/entities/assets_record_by_actions_item.dart';
import 'package:ignix/domain/user/entities/assets_record_item.dart';
import 'package:ignix/domain/user/entities/assets_record_type.dart';
import 'package:ignix/domain/user/entities/campaign_conf.dart';
import 'package:ignix/domain/user/entities/campaign_user.dart';
import 'package:ignix/domain/user/entities/invitee_list_item.dart';
import 'package:ignix/domain/user/entities/login_auth_token_resp.dart';
import 'package:ignix/domain/user/entities/nonce_for_login.dart';
import 'package:ignix/domain/user/entities/open_order_item.dart';
import 'package:ignix/domain/user/entities/position_history_item.dart';
import 'package:ignix/domain/user/entities/position_list_response.dart';
import 'package:ignix/domain/user/entities/qr_status_resp.dart';
import 'package:ignix/domain/user/entities/rebate_info_item.dart';
import 'package:ignix/domain/user/entities/rebate_list_item.dart';
import 'package:ignix/domain/user/entities/submit_order_result.dart';
import 'package:ignix/domain/user/entities/submit_update_open_order_tp_sl_result.dart';
import 'package:ignix/domain/user/entities/submit_update_position_collateral_result.dart';
import 'package:ignix/domain/user/entities/submit_update_position_tp_sl_result.dart';
import 'package:ignix/domain/user/entities/trade_history_item.dart';
import 'package:ignix/domain/user/entities/transaction_history_item.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:ignix/domain/user/req/nonce_login_request.dart';
import 'package:ignix/domain/user/req/submit_quick_survey_request.dart';
import 'package:dartz/dartz.dart';

abstract class UserRepository {
  Future<bool?> getHasAccept();

  Future<void> saveHasAccept(bool hasAccept);

  Future<void> saveAuthToken(String token);

  Future<String?> getAuthToken();

  Future<void> logout();

  Future<int?> getThemeMode();

  Future<void> saveNewTheme(int index);

  Future<bool?> getHasSeenWelcome();

  Future<void> saveHasSeenWelcome(bool hasSeen);

  Future<Either<Failure, LoginAuthTokenResp>> loginWithToken({LoginRequest? loginRequest, NonceLoginRequest? nonceLoginReuest});

  Future<Either<Failure, NonceForLogin>> nonceForLogin({required String address});

  Future<Either<Failure, String>> loginWithQuick();

  Future<Either<Failure, dynamic>> applyForLogin(ApplyForLoginRequest params);

  Future<Either<Failure, QrStatusResp>> getQrstatus(String params);

  Future<Either<Failure, UserAssets>> getUserAssets({String fillCoinSubInfo = "yes"});

  Future<Either<Failure, BaseListResponse<List<TradeHistoryItem>>>> getTradeHistory({
    required int pageNum,
    required int pageSize,
  });

  Future<Either<Failure, BaseListResponse<List<TransactionHistoryItem>>>> getTransactionHistory({
    required int pageNum,
    required int pageSize,
  });

  Future<Either<Failure, PositionListResponse>> getPositions({
    required String status,
    required int pageNum,
    required int pageSize,
  });

  Future<Either<Failure, BaseListResponse<List<OpenOrderItem>>>> getOpenOrder({
    required String status,
    required int pageNum,
    required int pageSize,
  });

  Future<Either<Failure, SubmitOrderResult>> submitOpenOrder({required SubmitOpenOrderRequest params});

  Future<Either<Failure, SubmitOrderResult>> submitMarketPriceCloseOrder(
      {required SubmitMarketPriceCloseOrderRequest params});

  Future<Either<Failure, SubmitOrderResult>> submitLimitPriceCloseOrder(
      {required SubmitLimitPriceCloseOrderRequest params});

  Future<Either<Failure, dynamic>> reverseOrder({required String positionId});

  Future<Either<Failure, dynamic>> cancelOrder({
    required String pairId,
    required String orderId,
    required int poolId,
  });

  Future<String?> getAccountId();

  Future<Either<Failure, AccountInfo>> getAccountInfo();

  Future<Either<Failure, AccountInfo>> updateUserName({required String userName});

  Future<Either<Failure, ListResponse<AssetsRecordItem>>> getAssetsRecord({required AssetsRecordType action});

  Future<Either<Failure, ListResponse<AssetsRecordByActionsItem>>> getAssetsRecordByActions(
      {required List<AssetsRecordType> actions});

  Future<Either<Failure, ListResponse<InviteeListItem>>> getInviteeListV2();

  Future<Either<Failure, ListResponse<RebateListItem>>> getRebateList();

  Future<Either<Failure, RebateInfoItem>> getRebateInfo();

  Future<Either<Failure, void>> setReferralCode({
    required SetReferralCodeRequest params,
  });

  Future<Either<Failure, SubmitUpdatePositionTpSlResult>> submitUpdatePositionTpSl({
    required SubmitUpdatePositionTpSlRequest params,
  });

  Future<Either<Failure, SubmitUpdateOpenOrderTpSlResult>> submitUpdateOpenOrderTpSl({
    required SubmitUpdateOpenOrderTpSlRequest params,
  });

  Future<Either<Failure, SubmitUpdatePositionCollateralResult>> submitUpdatePositionCollateral({
    required SubmitUpdatePositionCollateralRequest params,
  });

  Future<void> saveKLineGranularity(String granularity);

  Future<void> saveKLineMainIndicator(String mainIndicator);

  Future<void> saveKLineSubIndicator(String subIndicator);

  Future<String?> getKLineGranularity();

  Future<String?> getKLineMainIndicator();

  Future<String?> getKLineSubIndicator();

  Future<void> saveUserSelectedCollateralCoin(String coinId);

  Future<String?> getUserSelectedCollateralCoin();

  /// 获取活动信息
  Future<Either<Failure, CampaignConf>> getCampaignConf();

  Future<Either<Failure, CampaignUser>> getCampaignUserInfo();

  Future<String?> getUserSelectedPairId();

  Future<void> saveUserSelectedPairId(String pairId);

  Future<String?> getUserSelectedLeverage();

  Future<void> saveUserSelectedLeverage(String leverage);

  Future<String?> getUserSelectedOrderType();

  Future<void> saveUserSelectedOrderType(String orderTypeName);

  Future<String?> getUserSelectedOpenOrderType();

  Future<void> saveUserSelectedOpenOrderType(String openOrderTypeName);

  Future<String?> getUserSelectedPositionMode();

  Future<void> saveUserSelectedPositionMode(String positionModeName);

  Future<String?> getUserSelectedPositionType();

  Future<void> saveUserSelectedPositionType(String positionTypeName);

  Future<String?> getUserSelectedFeeMode();

  Future<void> saveUserSelectedFeeMode(String feeModeName);

  Future<void> saveUserSelectedCollateralAmount(String collateralAmount);

  Future<String?> getUserSelectedCollateralAmount();

  Future<bool?> getShowOrderConfirm();

  Future<void> saveShowOrderConfirm(bool isShow);

  Future<Either<Failure, void>> submitQuickSurvey({
    required SubmitQuickSurveyRequest params,
  });

  Future<bool> getUseAutoSwitchToMaxLeverage();

  Future<void> saveUseAutoSwitchToMaxLeverage(bool isUseAutoSwitchToMaxLeverage);

  Future<bool> getMaxLeverageChangeAlert();

  Future<void> saveMaxLeverageChangeAlert(bool isMaxLeverageChangeAlert);

  Future<bool> getUserInnovationByPairId(String pairId);

  Future<void> saveUserInnovationByPairId(String pairId);

  Future<Either<Failure, BaseListResponse<List<PositionHistoryItem>>>> getPositionHistory({
    required int pageNum,
    required int pageSize,
  });

  Future<void> saveKLineCandlestickStyle(String candlestickStyle);

  Future<String?> getKLineCandlestickStyle();
}
