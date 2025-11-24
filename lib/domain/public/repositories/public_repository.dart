import 'dart:async';

import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/base/result_state.dart';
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
import 'package:dartz/dartz.dart';

typedef FutureFlagCallback = void Function(bool);

abstract class PublicRepository {
  /// 获取app版本信息
  Future<Either<Failure, PublicAppInfo>> getAppInfo();

  /// 获取
  Future<bool> getFutureFlag(FutureFlagCallback callback);

  Future<bool> setFutureFlagEnd();

  Future<Either<Failure, ListResponse<PublicTradeItem>>> getTradeList();

  /// 每日统计
  Future<Either<Failure, PublicDailyStatus>> getPublicDailyStatus();

  /// 平台统计
  Future<Either<Failure, PublicPlatformStatus>> getPublicPlatformStatus();

  /// 平台交易对数据
  Future<Either<Failure, ListResponse<PairProfitItem>>> getPublicPairProfitStats();

  /// 我的交易对数据
  Future<Either<Failure, ListResponse<PairProfitItem>>> getAccountPairProfitStats();

  /// 活动接口
  /// @return
  Future<Either<Failure, ListResponse<PublicRankContestItem>>> getPublicRankContest();

  /// 单笔盈利
  /// @param dateRang   1W、1D、7D、M1、All
  /// @param orderBy    pnl, roe
  /// @return
  Future<Either<Failure, ListResponse<PublicRankPositionItem>>> getPublicRankPosition({
    String dateRang = "1W",
    String orderBy = "pnl",
    bool enabled = true,
  });

  /// 成交排行
  /// @param dateRang   1W、1D、7D、M1、All
  /// @param orderBy    pnl, roe
  /// @return
  Future<Either<Failure, ListResponse<PublicRankTradeItem>>> getPublicRankTrade({
    String dateRang = "1W",
    String orderBy = "pnl",
    bool enabled = true,
  });

  /// 用户排行
  /// @param dateRang   1W、1D、7D、M1、All
  /// @param orderBy    pnl, pnl_asc
  /// @return
  Future<Either<Failure, ListResponse<PublicRankAccountItem>>> getPublicRankAccount({
    String dateRang = "1W",
    String orderBy = "pnl",
    bool enabled = true,
  });

  /// 反佣排行
  /// @return
  Future<Either<Failure, ListResponse<PublicRankRebateItem>>> getPublicRankRebate({
    String dateRang = "All",
    bool enabled = true,
  });

  /// 获取交易配置
  Future<Either<Failure, TradingConfigs>> getTradingConfigs();

  /// 首页交易的曲线的
  Future<Either<Failure, ListResponse<HomePairsItem>>> getHomeParis();

  /// 公告列表
  Future<Either<Failure, NoticesInfo>> getNotices();

}
