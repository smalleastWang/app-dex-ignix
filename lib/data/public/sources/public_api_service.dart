import 'package:ignix/data/base/base_response.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/domain/public/entities/home_pairs_item.dart';
import 'package:ignix/domain/public/entities/notices_info.dart';
import 'package:ignix/domain/public/entities/pair_profit_item.dart';
import 'package:ignix/domain/public/entities/public_app_info.dart';
import 'package:ignix/domain/public/entities/public_daily_status_item.dart';
import 'package:ignix/domain/public/entities/public_platform_status_item.dart';
import 'package:ignix/domain/public/entities/public_rank_account_item.dart';
import 'package:ignix/domain/public/entities/public_rank_contest_item.dart';
import 'package:ignix/domain/public/entities/public_rank_position_item.dart';
import 'package:ignix/domain/public/entities/public_rank_rebate_item.dart';
import 'package:ignix/domain/public/entities/public_rank_trade_item.dart';
import 'package:ignix/domain/public/entities/public_trade_item.dart';
import 'package:ignix/domain/public/entities/trading_configs.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:gen/execute_extensions_annotations.dart';

part 'public_api_service.g.dart';

@GenerateExecuteExtensions()
@RestApi()
abstract class PublicApiService {
  factory PublicApiService(Dio dio) = _PublicApiService;

  @GET("/public/app/info")
  Future<BaseResponse<PublicAppInfo>> getAppInfo();

  @GET("/public/trade/list")
  Future<BaseResponse<ListResponse<PublicTradeItem>>> getPublicTradeList({
    @Query("page_num") int pageNum = 1,
    @Query("page_size") int pageSize = 100,
  });

  /// 每日统计
  @GET("/public/daily/stats")
  Future<BaseResponse<PublicDailyStatus>> getPublicDailyStatus();

  @GET("/public/stats/platform")
  Future<BaseResponse<PublicPlatformStatus>> getPublicPlatformStatus();

  /// 平台交易对数据
  @GET("/public/pair/profit/stats")
  Future<BaseResponse<ListResponse<PairProfitItem>>> getPublicPairProfitStats();

  /// 我的交易对数据
  @GET("/account/pair/profit/stats")
  Future<BaseResponse<ListResponse<PairProfitItem>>> getAccountPairProfitStats();

  /// 活动接口
  /// @return
  @GET("/public/rank/contest")
  Future<BaseResponse<ListResponse<PublicRankContestItem>>> getPublicRankContest({
    @Query("order_by") String orderBy = "roe",
  });

  /// 单笔盈利
  /// @param dateRang   1W、1D、7D、M1、All
  /// @param orderBy    pnl, roe
  /// @return
  @GET("/public/rank/position")
  Future<BaseResponse<ListResponse<PublicRankPositionItem>>> getPublicRankPosition({
    @Query("date_range") String dateRang = "1W",
    @Query("order_by") String orderBy = "pnl",
    @Query("enabled") bool enabled = true,
  });

  /// 成交排行
  /// @param dateRang   1W、1D、7D、M1、All
  /// @param orderBy    pnl, roe
  /// @return
  @GET("/public/rank/trade")
  Future<BaseResponse<ListResponse<PublicRankTradeItem>>> getPublicRankTrade({
    @Query("date_range") String dateRang = "1W",
    @Query("order_by") String orderBy = "pnl",
    @Query("enabled") bool enabled = true,
  });

  /// 用户排行
  /// @param dateRang   1W、1D、7D、M1、All
  /// @param orderBy    pnl, pnl_asc
  /// @return
  @GET("/public/rank/account")
  Future<BaseResponse<ListResponse<PublicRankAccountItem>>> getPublicRankAccount({
    @Query("date_range") String dateRang = "1W",
    @Query("order_by") String orderBy = "pnl",
    @Query("enabled") bool enabled = true,
  });

  /// 反佣排行
  /// @param dateRang   1W、1D、7D、M1、All
  /// @return
  @GET("/public/rank/rebate")
  Future<BaseResponse<ListResponse<PublicRankRebateItem>>> getPublicRankRebate({
    @Query("date_range") String dateRang = "All",
    @Query("enabled") bool enabled = true,
  });

  @GET("/public/trading/configs")
  Future<BaseResponse<TradingConfigs>> getTradingConfigs();

  @GET("/public/home/pairs")
  Future<BaseResponse<ListResponse<HomePairsItem>>> getHomePairs();

  @GET("/public/notice/list")
  Future<BaseResponse<NoticesInfo>> getNotices({
    @Query("type") String? type,
  });
}
