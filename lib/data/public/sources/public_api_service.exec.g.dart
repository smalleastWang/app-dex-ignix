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
import 'package:ignix/data/public/sources/public_api_service.dart';
import 'package:ignix/domain/public/entities/public_app_info.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/domain/public/entities/public_trade_item.dart';
import 'package:ignix/domain/public/entities/public_daily_status_item.dart';
import 'package:ignix/domain/public/entities/public_platform_status_item.dart';
import 'package:ignix/domain/public/entities/pair_profit_item.dart';
import 'package:ignix/domain/public/entities/public_rank_contest_item.dart';
import 'package:ignix/domain/public/entities/public_rank_position_item.dart';
import 'package:ignix/domain/public/entities/public_rank_trade_item.dart';
import 'package:ignix/domain/public/entities/public_rank_account_item.dart';
import 'package:ignix/domain/public/entities/public_rank_rebate_item.dart';
import 'package:ignix/domain/public/entities/trading_configs.dart';
import 'package:ignix/domain/public/entities/home_pairs_item.dart';
import 'package:ignix/domain/public/entities/notices_info.dart';

extension PublicApiServiceX on PublicApiService {
  Future<Either<Failure, PublicAppInfo>> getAppInfoE() {
    return executeRequest(() => getAppInfo());
  }

  Future<Either<Failure, ListResponse<PublicTradeItem>>> getPublicTradeListE(
      {int pageNum = 1, int pageSize = 100}) {
    return executeRequest(
        () => getPublicTradeList(pageNum: pageNum, pageSize: pageSize));
  }

  Future<Either<Failure, PublicDailyStatus>> getPublicDailyStatusE() {
    return executeRequest(() => getPublicDailyStatus());
  }

  Future<Either<Failure, PublicPlatformStatus>> getPublicPlatformStatusE() {
    return executeRequest(() => getPublicPlatformStatus());
  }

  Future<Either<Failure, ListResponse<PairProfitItem>>>
      getPublicPairProfitStatsE() {
    return executeRequest(() => getPublicPairProfitStats());
  }

  Future<Either<Failure, ListResponse<PairProfitItem>>>
      getAccountPairProfitStatsE() {
    return executeRequest(() => getAccountPairProfitStats());
  }

  Future<Either<Failure, ListResponse<PublicRankContestItem>>>
      getPublicRankContestE({String orderBy = "roe"}) {
    return executeRequest(() => getPublicRankContest(orderBy: orderBy));
  }

  Future<Either<Failure, ListResponse<PublicRankPositionItem>>>
      getPublicRankPositionE(
          {String dateRang = "1W",
          String orderBy = "pnl",
          bool enabled = true}) {
    return executeRequest(() => getPublicRankPosition(
        dateRang: dateRang, orderBy: orderBy, enabled: enabled));
  }

  Future<Either<Failure, ListResponse<PublicRankTradeItem>>>
      getPublicRankTradeE(
          {String dateRang = "1W",
          String orderBy = "pnl",
          bool enabled = true}) {
    return executeRequest(() => getPublicRankTrade(
        dateRang: dateRang, orderBy: orderBy, enabled: enabled));
  }

  Future<Either<Failure, ListResponse<PublicRankAccountItem>>>
      getPublicRankAccountE(
          {String dateRang = "1W",
          String orderBy = "pnl",
          bool enabled = true}) {
    return executeRequest(() => getPublicRankAccount(
        dateRang: dateRang, orderBy: orderBy, enabled: enabled));
  }

  Future<Either<Failure, ListResponse<PublicRankRebateItem>>>
      getPublicRankRebateE({String dateRang = "All", bool enabled = true}) {
    return executeRequest(
        () => getPublicRankRebate(dateRang: dateRang, enabled: enabled));
  }

  Future<Either<Failure, TradingConfigs>> getTradingConfigsE() {
    return executeRequest(() => getTradingConfigs());
  }

  Future<Either<Failure, ListResponse<HomePairsItem>>> getHomePairsE() {
    return executeRequest(() => getHomePairs());
  }

  Future<Either<Failure, NoticesInfo>> getNoticesE({String? type}) {
    return executeRequest(() => getNotices(type: type));
  }
}
