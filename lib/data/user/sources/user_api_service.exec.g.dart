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
import 'package:ignix/data/user/sources/user_api_service.dart';
import 'package:ignix/domain/user/entities/login_auth_token_resp.dart';
import 'package:ignix/domain/user/entities/nonce_for_login.dart';
import 'package:ignix/domain/user/entities/qr_status_resp.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:ignix/data/base/base_list_response.dart';
import 'package:ignix/domain/user/entities/trade_history_item.dart';
import 'package:ignix/domain/user/entities/account_info.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/domain/user/entities/assets_record_item.dart';
import 'package:ignix/domain/user/entities/assets_record_by_actions_item.dart';
import 'package:ignix/domain/user/entities/invitee_list_item.dart';
import 'package:ignix/domain/user/entities/invitee_list_item_v3.dart';
import 'package:ignix/domain/user/entities/rebate_list_item.dart';
import 'package:ignix/domain/user/entities/rebate_list_item_v3.dart';
import 'package:ignix/domain/user/entities/rebate_info_item.dart';
import 'package:ignix/domain/user/entities/transaction_history_item.dart';
import 'package:ignix/domain/user/entities/position_list_response.dart';
import 'package:ignix/domain/user/entities/open_order_item.dart';
import 'package:ignix/domain/user/entities/submit_order_result.dart';
import 'package:ignix/domain/user/entities/submit_update_position_tp_sl_result.dart';
import 'package:ignix/domain/user/entities/submit_update_open_order_tp_sl_result.dart';
import 'package:ignix/domain/user/entities/submit_update_position_collateral_result.dart';
import 'package:ignix/domain/user/entities/campaign_conf.dart';
import 'package:ignix/domain/user/entities/campaign_user.dart';
import 'package:ignix/domain/user/entities/position_history_item.dart';

extension UserApiServiceX on UserApiService {
  Future<Either<Failure, LoginAuthTokenResp>> loginWithTokenE(
      {String? loginRequestJson, required Map<String, dynamic> params}) {
    return executeRequest(() =>
        loginWithToken(loginRequestJson: loginRequestJson, params: params));
  }

  Future<Either<Failure, NonceForLogin>> nonceForLoginE(
      {required Map<String, dynamic> params}) {
    return executeRequest(() => nonceForLogin(params: params));
  }

  Future<Either<Failure, String>> loginWithQuickE(
      {required Map<String, dynamic> params}) {
    return executeRequest(() => loginWithQuick(params: params));
  }

  Future<Either<Failure, dynamic>> applyForLoginE(
      {required Map<String, dynamic> params}) {
    return executeRequest(() => applyForLogin(params: params));
  }

  Future<Either<Failure, QrStatusResp>> getQrstatusE(String code) {
    return executeRequest(() => getQrstatus(code));
  }

  Future<Either<Failure, UserAssets>> getUserAssetsE(
      {String fillCoinSubInfo = "yes"}) {
    return executeRequest(
        () => getUserAssets(fillCoinSubInfo: fillCoinSubInfo));
  }

  Future<Either<Failure, BaseListResponse<List<TradeHistoryItem>>>>
      getTradeHistoryE({required int pageNum, required int pageSize}) {
    return executeRequest(
        () => getTradeHistory(pageNum: pageNum, pageSize: pageSize));
  }

  Future<Either<Failure, AccountInfo>> getAccountInfoE() {
    return executeRequest(() => getAccountInfo());
  }

  Future<Either<Failure, dynamic>> updateUserNameE(
      {required Map<String, dynamic> params}) {
    return executeRequest(() => updateUserName(params: params));
  }

  Future<Either<Failure, ListResponse<AssetsRecordItem>>> getAssetsRecordE(
      {required String accountId,
      required String action,
      int pageNum = 1,
      int pageSize = 100}) {
    return executeRequest(() => getAssetsRecord(
        accountId: accountId,
        action: action,
        pageNum: pageNum,
        pageSize: pageSize));
  }

  Future<Either<Failure, ListResponse<AssetsRecordByActionsItem>>>
      getAssetsRecordByActionsE(
          {required String accountId,
          required String actions,
          int pageNum = 1,
          int pageSize = 100}) {
    return executeRequest(() => getAssetsRecordByActions(
        accountId: accountId,
        actions: actions,
        pageNum: pageNum,
        pageSize: pageSize));
  }

  Future<Either<Failure, ListResponse<InviteeListItem>>> getInviteeListV2E(
      {int pageNum = 1, int pageSize = 100}) {
    return executeRequest(
        () => getInviteeListV2(pageNum: pageNum, pageSize: pageSize));
  }

  Future<Either<Failure, ListResponse<InviteeListItemV3>>> getInviteeListV3E(
      {int pageNum = 1, int pageSize = 100}) {
    return executeRequest(
        () => getInviteeListV3(pageNum: pageNum, pageSize: pageSize));
  }

  Future<Either<Failure, ListResponse<RebateListItem>>> getRebateListE(
      {int pageNum = 1, int pageSize = 100}) {
    return executeRequest(
        () => getRebateList(pageNum: pageNum, pageSize: pageSize));
  }

  Future<Either<Failure, ListResponse<RebateListItemV3>>> getRebateListV3E(
      {int pageNum = 1, int pageSize = 100}) {
    return executeRequest(
        () => getRebateListV3(pageNum: pageNum, pageSize: pageSize));
  }

  Future<Either<Failure, RebateInfoItem>> getRebateInfoE() {
    return executeRequest(() => getRebateInfo());
  }

  Future<Either<Failure, dynamic>> setReferralCodeE(
      {required Map<String, dynamic> params}) {
    return executeRequest(() => setReferralCode(params: params));
  }

  Future<Either<Failure, BaseListResponse<List<TransactionHistoryItem>>>>
      getTransactionHistoryE({required int pageNum, required int pageSize}) {
    return executeRequest(
        () => getTransactionHistory(pageNum: pageNum, pageSize: pageSize));
  }

  Future<Either<Failure, PositionListResponse>> getPositionE(
      {required String status, required int pageNum, required int pageSize}) {
    return executeRequest(() =>
        getPosition(status: status, pageNum: pageNum, pageSize: pageSize));
  }

  Future<Either<Failure, BaseListResponse<List<OpenOrderItem>>>> getOpenOrderE(
      {required String status, required int pageNum, required int pageSize}) {
    return executeRequest(() =>
        getOpenOrder(status: status, pageNum: pageNum, pageSize: pageSize));
  }

  Future<Either<Failure, SubmitOrderResult>> submitOpenOrderE(
      {required Map<String, dynamic> params}) {
    return executeRequest(() => submitOpenOrder(params: params));
  }

  Future<Either<Failure, SubmitOrderResult>> submitCloseOrderE(
      {required Map<String, dynamic> params}) {
    return executeRequest(() => submitCloseOrder(params: params));
  }

  Future<Either<Failure, dynamic>> reverseOrderE(
      {required Map<String, dynamic> params}) {
    return executeRequest(() => reverseOrder(params: params));
  }

  Future<Either<Failure, dynamic>> cancelOrderE(
      {required Map<String, dynamic> params}) {
    return executeRequest(() => cancelOrder(params: params));
  }

  Future<Either<Failure, SubmitUpdatePositionTpSlResult>>
      submitUpdatePositionTpSlE({required Map<String, dynamic> params}) {
    return executeRequest(() => submitUpdatePositionTpSl(params: params));
  }

  Future<Either<Failure, SubmitUpdateOpenOrderTpSlResult>>
      submitUpdateOpenOrderTpSlE({required Map<String, dynamic> params}) {
    return executeRequest(() => submitUpdateOpenOrderTpSl(params: params));
  }

  Future<Either<Failure, SubmitUpdatePositionCollateralResult>>
      submitUpdatePositionCollateralE({required Map<String, dynamic> params}) {
    return executeRequest(() => submitUpdatePositionCollateral(params: params));
  }

  Future<Either<Failure, CampaignConf>> getCampaignConfE() {
    return executeRequest(() => getCampaignConf());
  }

  Future<Either<Failure, CampaignUser>> getCampaignUserInfoE() {
    return executeRequest(() => getCampaignUserInfo());
  }

  Future<Either<Failure, dynamic>> submitQuickSurveyE(
      {required Map<String, dynamic> params}) {
    return executeRequest(() => submitQuickSurvey(params: params));
  }

  Future<Either<Failure, BaseListResponse<List<PositionHistoryItem>>>>
      getPositionHistoryE({required int pageNum, required int pageSize}) {
    return executeRequest(
        () => getPositionHistory(pageNum: pageNum, pageSize: pageSize));
  }
}
