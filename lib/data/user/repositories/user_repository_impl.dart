import 'dart:convert';

import 'package:ignix/core/constants.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/core/local_storage/preference_helper.dart';
import 'package:ignix/core/utils/network_utils.dart';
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
import 'package:ignix/data/user/sources/user_api_service.dart';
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
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:ignix/domain/user/req/nonce_login_request.dart';
import 'package:ignix/domain/user/req/submit_quick_survey_request.dart';
import 'package:dartz/dartz.dart';

class UserRepositoryImpl implements UserRepository {
  final PreferenceHelper _helper;
  final UserApiService _apiService;

  UserRepositoryImpl({
    required PreferenceHelper helper,
    required UserApiService apiService,
  })  : _helper = helper,
        _apiService = apiService;

  @override
  Future<bool?> getHasAccept() => _helper.getBool(PreferenceKeys.hasAccept);

  @override
  Future<void> saveHasAccept(bool hasAccept) => _helper.set(PreferenceKeys.hasAccept, hasAccept);

  @override
  Future<void> saveAuthToken(String token) => _helper.set(PreferenceKeys.authToken, token);

  @override
  Future<String?> getAuthToken() => _helper.get(PreferenceKeys.authToken);

  @override
  Future<void> logout() {
    _helper.delete(PreferenceKeys.authToken);
    return _helper.reload();
  }

  @override
  Future<int?> getThemeMode() => _helper.getInt(PreferenceKeys.themeMode);

  @override
  Future<void> saveNewTheme(int index) => _helper.set(PreferenceKeys.themeMode, index);

  @override
  Future<bool?> getHasSeenWelcome() async => _helper.getBool(PreferenceKeys.hasSeenWelcome);

  @override
  Future<void> saveHasSeenWelcome(bool hasSeen) => _helper.set(PreferenceKeys.hasSeenWelcome, hasSeen);

  @override
  Future<Either<Failure, LoginAuthTokenResp>> loginWithToken(
      {LoginRequest? loginRequest, NonceLoginRequest? nonceLoginReuest}) async {
    return executeRequest(
      () => _apiService.loginWithToken(
          loginRequestJson: loginRequest != null ? jsonEncode(loginRequest.toJson()) : null,
          params: nonceLoginReuest != null ? nonceLoginReuest.toJson() : {}),
    );
  }

  @override
  Future<Either<Failure, NonceForLogin>> nonceForLogin({required String address}) async {
    return executeRequest(() => _apiService.nonceForLogin(params: {"address": address}));
  }

  @override
  Future<Either<Failure, String>> loginWithQuick() async {
    return executeRequest(() => _apiService.loginWithQuick(params: {
          "address": Env.address,
          "verify_code": Env.verifyCode,
        }));
  }

  @override
  Future<Either<Failure, dynamic>> applyForLogin(ApplyForLoginRequest params) async {
    return executeRequest(() => _apiService.applyForLogin(params: params.toJson()));
  }

  @override
  Future<Either<Failure, QrStatusResp>> getQrstatus(String params) async {
    return executeRequest(() => _apiService.getQrstatus(params));
  }

  @override
  Future<Either<Failure, UserAssets>> getUserAssets({String fillCoinSubInfo = "yes"}) {
    return executeRequest(() => _apiService.getUserAssets(fillCoinSubInfo: fillCoinSubInfo));
  }

  @override
  Future<Either<Failure, BaseListResponse<List<TradeHistoryItem>>>> getTradeHistory({
    required int pageNum,
    required int pageSize,
  }) {
    return executeRequest(() => _apiService.getTradeHistory(pageNum: pageNum, pageSize: pageSize));
  }

  @override
  Future<Either<Failure, BaseListResponse<List<TransactionHistoryItem>>>> getTransactionHistory({
    required int pageNum,
    required int pageSize,
  }) {
    return executeRequest(() => _apiService.getTransactionHistory(pageNum: pageNum, pageSize: pageSize));
  }

  @override
  Future<Either<Failure, PositionListResponse>> getPositions({
    required String status,
    required int pageNum,
    required int pageSize,
  }) {
    return executeRequest(
      () => _apiService.getPosition(
        status: status,
        pageNum: pageNum,
        pageSize: pageSize,
      ),
    );
  }

  @override
  Future<Either<Failure, BaseListResponse<List<OpenOrderItem>>>> getOpenOrder({
    required String status,
    required int pageNum,
    required int pageSize,
  }) {
    return executeRequest(
      () => _apiService.getOpenOrder(
        status: status,
        pageNum: pageNum,
        pageSize: pageSize,
      ),
    );
  }

  @override
  Future<Either<Failure, SubmitOrderResult>> submitOpenOrder({required SubmitOpenOrderRequest params}) {
    return executeRequest(() => _apiService.submitOpenOrder(params: params.toJson()));
  }

  @override
  Future<Either<Failure, SubmitOrderResult>> submitMarketPriceCloseOrder(
      {required SubmitMarketPriceCloseOrderRequest params}) {
    return executeRequest(() => _apiService.submitCloseOrder(params: params.toJson()));
  }

  @override
  Future<Either<Failure, SubmitOrderResult>> submitLimitPriceCloseOrder(
      {required SubmitLimitPriceCloseOrderRequest params}) {
    return executeRequest(() => _apiService.submitCloseOrder(params: params.toJson()));
  }

  @override
  Future<Either<Failure, dynamic>> reverseOrder({required String positionId}) {
    return executeRequest(
      () => _apiService.reverseOrder(
        params: {"position_id": positionId, "quick_type": "Reverse"},
      ),
    );
  }

  @override
  Future<Either<Failure, dynamic>> cancelOrder({
    required String pairId,
    required String orderId,
    required int poolId,
  }) {
    return executeRequest(
      () => _apiService.cancelOrder(
        params: {
          "pair_id": pairId,
          "order_id": orderId,
          "pool_id": poolId,
        },
      ),
    );
  }

  @override
  Future<Either<Failure, AccountInfo>> getAccountInfo() async {
    Either<Failure, AccountInfo> infoResp = await executeRequest(() => _apiService.getAccountInfo());
    if (infoResp.isLeft()) {
      return Left((infoResp as Left<Failure, AccountInfo>).value);
    }

    AccountInfo info = (infoResp as Right<Failure, AccountInfo>).value;
    await _helper.set(PreferenceKeys.accountId, info.thirdParty?.accountId);
    await _helper.set(PreferenceKeys.accountInfo, jsonEncode(info.toJson()));
    return Right(info);
  }

  @override
  Future<String?> getAccountId() async {
    return await _helper.get(PreferenceKeys.accountId);
  }

  @override
  Future<Either<Failure, AccountInfo>> updateUserName({required String userName}) async {
    Map<String, dynamic> params = {"user_name": userName};
    Either<Failure, void> infoResp = await executeRequest(() => _apiService.updateUserName(params: params));
    if (infoResp.isLeft()) {
      return Left((infoResp as Left<Failure, void>).value);
    }

    String? strJson = await _helper.get(PreferenceKeys.accountInfo);
    if (strJson == null) {
      return Left(Failure.unknown(message: "unknown"));
    }
    final Map<String, Object?> json = jsonDecode(strJson);
    json["user_name"] = userName;
    final info = AccountInfo.fromJson(json);
    return Right(info);
  }

  @override
  Future<Either<Failure, ListResponse<AssetsRecordItem>>> getAssetsRecord({
    required AssetsRecordType action,
  }) async {
    String? accountId = await _helper.get(PreferenceKeys.accountId);
    if (accountId != null) {
      return executeRequest(() => _apiService.getAssetsRecord(
            accountId: accountId,
            action: action.value.toString(),
          ));
    } else {
      return Left(Failure.unknown(message: "account_id not null"));
    }
  }

  @override
  Future<Either<Failure, ListResponse<AssetsRecordByActionsItem>>> getAssetsRecordByActions({
    required List<AssetsRecordType> actions,
  }) async {
    String? accountId = await _helper.get(PreferenceKeys.accountId);
    if (accountId != null) {
      return executeRequest(() => _apiService.getAssetsRecordByActions(
            accountId: accountId,
            actions: actions.toValueString,
          ));
    } else {
      return Left(Failure.unknown(message: "account_id not null"));
    }
  }

  @override
  Future<Either<Failure, ListResponse<InviteeListItem>>> getInviteeListV2() async {
    return executeRequest(() => _apiService.getInviteeListV2());
  }

  @override
  Future<Either<Failure, RebateInfoItem>> getRebateInfo() async {
    return executeRequest(() => _apiService.getRebateInfo());
  }

  @override
  Future<Either<Failure, ListResponse<RebateListItem>>> getRebateList() async {
    return executeRequest(() => _apiService.getRebateList());
  }

  @override
  Future<Either<Failure, void>> setReferralCode({
    required SetReferralCodeRequest params,
  }) async {
    return executeRequest(() => _apiService.setReferralCode(params: params.toJson()));
  }

  @override
  Future<Either<Failure, SubmitUpdatePositionTpSlResult>> submitUpdatePositionTpSl({
    required SubmitUpdatePositionTpSlRequest params,
  }) {
    return executeRequest(() => _apiService.submitUpdatePositionTpSl(params: params.toJson()));
  }

  @override
  Future<Either<Failure, SubmitUpdateOpenOrderTpSlResult>> submitUpdateOpenOrderTpSl({
    required SubmitUpdateOpenOrderTpSlRequest params,
  }) {
    return executeRequest(() => _apiService.submitUpdateOpenOrderTpSl(params: params.toJson()));
  }

  @override
  Future<Either<Failure, SubmitUpdatePositionCollateralResult>> submitUpdatePositionCollateral({
    required SubmitUpdatePositionCollateralRequest params,
  }) {
    return executeRequest(() => _apiService.submitUpdatePositionCollateral(params: params.toJson()));
  }

  @override
  Future<void> saveKLineGranularity(String granularity) => _helper.set(PreferenceKeys.kLineGranularity, granularity);

  @override
  Future<void> saveKLineMainIndicator(String mainIndicator) =>
      _helper.set(PreferenceKeys.kLineMainIndicator, mainIndicator);

  @override
  Future<void> saveKLineSubIndicator(String subIndicator) =>
      _helper.set(PreferenceKeys.kLineSubIndicator, subIndicator);

  @override
  Future<String?> getKLineGranularity() => _helper.get(PreferenceKeys.kLineGranularity);

  @override
  Future<String?> getKLineMainIndicator() => _helper.get(PreferenceKeys.kLineMainIndicator);

  @override
  Future<String?> getKLineSubIndicator() => _helper.get(PreferenceKeys.kLineSubIndicator);

  @override
  Future<String?> getUserSelectedCollateralCoin() => _helper.get(PreferenceKeys.userSelectedCollateralCoin);

  @override
  Future<void> saveUserSelectedCollateralCoin(String coinId) {
    return _helper.set(PreferenceKeys.userSelectedCollateralCoin, coinId);
  }

  @override
  Future<Either<Failure, CampaignConf>> getCampaignConf() async {
    return executeRequest(() => _apiService.getCampaignConf());
  }

  @override
  Future<Either<Failure, CampaignUser>> getCampaignUserInfo() async {
    return executeRequest(() => _apiService.getCampaignUserInfo());
  }

  @override
  Future<String?> getUserSelectedPairId() {
    return _helper.get(PreferenceKeys.userSelectedPairId);
  }

  @override
  Future<void> saveUserSelectedPairId(String pairId) {
    return _helper.set(PreferenceKeys.userSelectedPairId, pairId);
  }

  @override
  Future<String?> getUserSelectedLeverage() {
    return _helper.get(PreferenceKeys.userSelectedLeverage);
  }

  @override
  Future<void> saveUserSelectedLeverage(String leverage) {
    return _helper.set(PreferenceKeys.userSelectedLeverage, leverage);
  }

  @override
  Future<String?> getUserSelectedOrderType() {
    return _helper.get(PreferenceKeys.userSelectedOrderType);
  }

  @override
  Future<void> saveUserSelectedOrderType(String orderTypeName) {
    return _helper.set(PreferenceKeys.userSelectedOrderType, orderTypeName);
  }

  @override
  Future<String?> getUserSelectedOpenOrderType() {
    return _helper.get(PreferenceKeys.userSelectedOpenOrderType);
  }

  @override
  Future<void> saveUserSelectedOpenOrderType(String openOrderTypeName) {
    return _helper.set(PreferenceKeys.userSelectedOpenOrderType, openOrderTypeName);
  }

  @override
  Future<String?> getUserSelectedPositionMode() {
    return _helper.get(PreferenceKeys.userSelectedPositionMode);
  }

  @override
  Future<void> saveUserSelectedPositionMode(String positionModeName) {
    return _helper.set(PreferenceKeys.userSelectedPositionMode, positionModeName);
  }

  @override
  Future<String?> getUserSelectedPositionType() {
    return _helper.get(PreferenceKeys.userSelectedPositionType);
  }

  @override
  Future<void> saveUserSelectedPositionType(String positionTypeName) {
    return _helper.set(PreferenceKeys.userSelectedPositionType, positionTypeName);
  }

  @override
  Future<String?> getUserSelectedFeeMode() {
    return _helper.get(PreferenceKeys.userSelectedFeeMode);
  }

  @override
  Future<void> saveUserSelectedFeeMode(String feeModeName) {
    return _helper.set(PreferenceKeys.userSelectedFeeMode, feeModeName);
  }

  @override
  Future<String?> getUserSelectedCollateralAmount() {
    return _helper.get(PreferenceKeys.userSelectedCollateralAmount);
  }

  @override
  Future<void> saveUserSelectedCollateralAmount(String collateralAmount) {
    return _helper.set(PreferenceKeys.userSelectedCollateralAmount, collateralAmount);
  }

  @override
  Future<bool?> getShowOrderConfirm() {
    return _helper.getBool(PreferenceKeys.showOrderConfirm);
  }

  @override
  Future<void> saveShowOrderConfirm(bool isShow) {
    return _helper.set(PreferenceKeys.showOrderConfirm, isShow);
  }

  @override
  Future<Either<Failure, void>> submitQuickSurvey({
    required SubmitQuickSurveyRequest params,
  }) async {
    return executeRequest(() => _apiService.submitQuickSurvey(params: params.toJson()));
  }

  @override
  Future<bool> getUseAutoSwitchToMaxLeverage() async {
    return await _helper.getBool(PreferenceKeys.isUseAutoSwitchToMaxLeverage) ?? false;
  }

  @override
  Future<void> saveUseAutoSwitchToMaxLeverage(bool isUseAutoSwitchToMaxLeverage) {
    return _helper.set(PreferenceKeys.isUseAutoSwitchToMaxLeverage, isUseAutoSwitchToMaxLeverage);
  }

  @override
  Future<bool> getMaxLeverageChangeAlert() async {
    return await _helper.getBool(PreferenceKeys.isMaxLeverageChangeAlert) ?? false;
  }

  @override
  Future<void> saveMaxLeverageChangeAlert(bool isMaxLeverageChangeAlert) {
    return _helper.set(PreferenceKeys.isMaxLeverageChangeAlert, isMaxLeverageChangeAlert);
  }

  @override
  Future<bool> getUserInnovationByPairId(String pairId) async {
    return await _helper.getBool("${PreferenceKeys.isInnovationConfirmAlertWithPairId}_$pairId") ?? false;
  }

  @override
  Future<void> saveUserInnovationByPairId(String pairId) async {
    return _helper.set("${PreferenceKeys.isInnovationConfirmAlertWithPairId}_$pairId", true);
  }

  @override
  Future<Either<Failure, BaseListResponse<List<PositionHistoryItem>>>> getPositionHistory({
    required int pageNum,
    required int pageSize,
  }) {
    return executeRequest(() => _apiService.getPositionHistory(pageNum: pageNum, pageSize: pageSize));
  }

  @override
  Future<void> saveKLineCandlestickStyle(String candlestickStyle) =>
      _helper.set(PreferenceKeys.kLineCandlestickStyle, candlestickStyle);

  @override
  Future<String?> getKLineCandlestickStyle() => _helper.get(PreferenceKeys.kLineCandlestickStyle);
}
