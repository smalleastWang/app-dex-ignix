import 'package:gen/execute_extensions_annotations.dart';
import 'package:ignix/data/base/base_list_response.dart';
import 'package:ignix/data/base/base_response.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/domain/user/entities/account_info.dart';
import 'package:ignix/domain/user/entities/apply_for_login_resp.dart';
import 'package:ignix/domain/user/entities/assets_record_by_actions_item.dart';
import 'package:ignix/domain/user/entities/assets_record_item.dart';
import 'package:ignix/domain/user/entities/campaign_conf.dart';
import 'package:ignix/domain/user/entities/campaign_user.dart';
import 'package:ignix/domain/user/entities/invitee_list_item.dart';
import 'package:ignix/domain/user/entities/invitee_list_item_v3.dart';
import 'package:ignix/domain/user/entities/login_auth_token_resp.dart';
import 'package:ignix/domain/user/entities/nonce_for_login.dart';
import 'package:ignix/domain/user/entities/open_order_item.dart';
import 'package:ignix/domain/user/entities/position_history_item.dart';
import 'package:ignix/domain/user/entities/position_list_response.dart';
import 'package:ignix/domain/user/entities/qr_status_resp.dart';
import 'package:ignix/domain/user/entities/rebate_info_item.dart';
import 'package:ignix/domain/user/entities/rebate_list_item.dart';
import 'package:ignix/domain/user/entities/rebate_list_item_v3.dart';
import 'package:ignix/domain/user/entities/submit_order_result.dart';
import 'package:ignix/domain/user/entities/submit_update_open_order_tp_sl_result.dart';
import 'package:ignix/domain/user/entities/submit_update_position_collateral_result.dart';
import 'package:ignix/domain/user/entities/submit_update_position_tp_sl_result.dart';
import 'package:ignix/domain/user/entities/trade_history_item.dart';
import 'package:ignix/domain/user/entities/transaction_history_item.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'user_api_service.g.dart';

@GenerateExecuteExtensions()
@RestApi()
abstract class UserApiService {
  factory UserApiService(Dio dio) = _UserApiService;

  @POST("/api/v1/third-party/auth/token")
  Future<BaseResponse<LoginAuthTokenResp>> loginWithToken({
    @Header('authorization') String? loginRequestJson,
    @Body() required Map<String, dynamic> params,
  });

  /// wallet connect
  @POST("/login/nonce")
  Future<BaseResponse<NonceForLogin>> nonceForLogin({
    @Body() required Map<String, dynamic> params,
  });

  @POST("/quick/login")
  Future<BaseResponse<String>> loginWithQuick({
    @Body() required Map<String, dynamic> params,
  });

  /// 二维码扫描后 申请登录接口:
  @POST("/account/app/scan/qrcode")
  Future<BaseResponse<dynamic>> applyForLogin({
    @Body() required Map<String, dynamic> params,
  });

  // 二维码扫描后 状态查询 
  @GET("/account/qrcode/status")
  Future<BaseResponse<QrStatusResp>> getQrstatus(@Query("code") String code);

  @GET("/account/assets")
  Future<BaseResponse<UserAssets>> getUserAssets({@Query("fill_coin_sub_info") String fillCoinSubInfo = "yes"});

  @GET("/account/trade/list")
  Future<BaseResponse<BaseListResponse<List<TradeHistoryItem>>>> getTradeHistory({
    @Query("page_num") required int pageNum,
    @Query("page_size") required int pageSize,
  });

  /// 用户信息
  @GET("/account/info")
  Future<BaseResponse<AccountInfo>> getAccountInfo();

  /// 修改用户昵称
  @POST("/account/username/update")
  Future<BaseResponse> updateUserName({
    @Body(nullToAbsent: true) required Map<String, dynamic> params,
  });

  /// 资产
  @GET("/account/assets/records")
  Future<BaseResponse<ListResponse<AssetsRecordItem>>> getAssetsRecord({
    @Query("account_id") required String accountId,
    @Query("action") required String action,
    @Query("page_num") int pageNum = 1,
    @Query("page_size") int pageSize = 100,
  });

  /// 资产 // 26,27
  @GET("/account/assets/records/by/actions")
  Future<BaseResponse<ListResponse<AssetsRecordByActionsItem>>> getAssetsRecordByActions({
    @Query("account_id") required String accountId,
    @Query("actions", encoded: true) required String actions,
    @Query("page_num") int pageNum = 1,
    @Query("page_size") int pageSize = 100,
  });

  /// 返佣明细列表(invitee list)
  @GET("/account/mrebate/invitees")
  Future<BaseResponse<ListResponse<InviteeListItem>>> getInviteeListV2({
    @Query("page_num") int pageNum = 1,
    @Query("page_size") int pageSize = 100,
  });

  @GET("/account/rebate/invitees")
  Future<BaseResponse<ListResponse<InviteeListItemV3>>> getInviteeListV3({
    @Query("page") int pageNum = 1,
    @Query("page_size") int pageSize = 100,
  });


  /// 返佣明细列表(rebate list)
  @GET("/account/mrebate/history")
  Future<BaseResponse<ListResponse<RebateListItem>>> getRebateList({
    @Query("page_num") int pageNum = 1,
    @Query("page_size") int pageSize = 100,
  });

  @GET("/account/rebate/split/history")
  Future<BaseResponse<ListResponse<RebateListItemV3>>> getRebateListV3({
    @Query("page") int pageNum = 1,
    @Query("page_size") int pageSize = 100,
  });

  /// 返佣(rebate info)
  @GET("/account/rebate/info")
  Future<BaseResponse<RebateInfoItem>> getRebateInfo();

  /// 管理-设置推荐人(set referrer)
  @POST("/account/mrebate/referrer/set")
  Future<BaseResponse> setReferralCode({
    @Body(nullToAbsent: true) required Map<String, dynamic> params,
  });

  @GET("/account/trade/cash/list")
  Future<BaseResponse<BaseListResponse<List<TransactionHistoryItem>>>> getTransactionHistory({
    @Query("page_num") required int pageNum,
    @Query("page_size") required int pageSize,
  });

  @GET("/account/position/list")
  Future<BaseResponse<PositionListResponse>> getPosition({
    @Query("status") required String status,
    @Query("page_num") required int pageNum,
    @Query("page_size") required int pageSize,
  });

  @GET("/account/order/list")
  Future<BaseResponse<BaseListResponse<List<OpenOrderItem>>>> getOpenOrder({
    @Query("status") required String status,
    @Query("page_num") required int pageNum,
    @Query("page_size") required int pageSize,
  });

  @POST("/account/order/submit")
  Future<BaseResponse<SubmitOrderResult>> submitOpenOrder({@Body() required Map<String, dynamic> params});

  @POST("/account/order/submit")
  Future<BaseResponse<SubmitOrderResult>> submitCloseOrder({@Body() required Map<String, dynamic> params});

  @POST("/account/order/quick")
  Future<BaseResponse<dynamic>> reverseOrder({@Body() required Map<String, dynamic> params});

  @POST("/account/order/cancel")
  Future<BaseResponse<dynamic>> cancelOrder({@Body() required Map<String, dynamic> params});

  @POST("/account/order/remend")
  Future<BaseResponse<SubmitUpdatePositionTpSlResult>> submitUpdatePositionTpSl({
    @Body() required Map<String, dynamic> params,
  });

  @POST("/account/order/remend")
  Future<BaseResponse<SubmitUpdateOpenOrderTpSlResult>> submitUpdateOpenOrderTpSl({
    @Body() required Map<String, dynamic> params,
  });

  @POST("/account/order/transfer")
  Future<BaseResponse<SubmitUpdatePositionCollateralResult>> submitUpdatePositionCollateral({
    @Body() required Map<String, dynamic> params,
  });

  /// 活动数据接口
  @GET("/public/voucher/conf")
  Future<BaseResponse<CampaignConf>> getCampaignConf();

  /// 活动数据接口
  @GET("/account/voucher/task/stage")
  Future<BaseResponse<CampaignUser>> getCampaignUserInfo();

  /// 用户调查接口
  @POST("/account/survey/submit")
  Future<BaseResponse> submitQuickSurvey({
    @Body() required Map<String, dynamic> params,
  });

  @GET("/account/position/history")
  Future<BaseResponse<BaseListResponse<List<PositionHistoryItem>>>> getPositionHistory({
    @Query("page_num") required int pageNum,
    @Query("page_size") required int pageSize,
  });
}
