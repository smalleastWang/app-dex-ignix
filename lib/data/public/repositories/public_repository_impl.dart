import 'dart:async';

import 'package:ignix/core/local_storage/preference_helper.dart';
import 'package:ignix/core/utils/network_utils.dart';
import 'package:ignix/core/utils/request_headers_utils.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/public/sources/public_api_service.dart';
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
import 'package:ignix/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class PublicRepositoryImpl implements PublicRepository {
  final PreferenceHelper _helper;
  final PublicApiService _apiService;

  static final List<Timer> _listTimer = [];

  Timer? _timer;

  PublicRepositoryImpl({
    required PreferenceHelper helper,
    required PublicApiService apiService,
  })  : _helper = helper,
        _apiService = apiService;

  @override
  Future<Either<Failure, PublicAppInfo>> getAppInfo() async {
    return executeRequest(() => _apiService.getAppInfo());
  }

  @override
  Future<bool> getFutureFlag(FutureFlagCallback callback) async {
    final key = (await RequestHeadersUtils.getVersionCode()).toString();
    bool? futureFlag = await _helper.getBool(key);
    if (futureFlag != null) {
      return futureFlag;
    }

    for (var time in _listTimer) {
      time.cancel();
    }

    _timer?.cancel();
    _timer = Timer.periodic(Duration(minutes: 1), (timer) {
      _getFutureFlag(key, callback);
    });
    if (_timer != null) {
      _listTimer.add(_timer!);
    }

    return true;
  }

  @override
  Future<bool> setFutureFlagEnd() async {
    for (var time in _listTimer) {
      time.cancel();
    }
    return true;
  }

  Future<void> _getFutureFlag(String key, FutureFlagCallback callback) async {
    final appInfo = await getAppInfo();
    if (appInfo.isRight()) {
      final versionInfo = (appInfo as Right<Failure, PublicAppInfo>).value;
      final currentVersionCodeInt = int.parse(key);
      if (currentVersionCodeInt <= (versionInfo.versionCode ?? 0)) {
        _helper.set(key, false);
        callback.call(false);
        _timer?.cancel();
      }
    }
  }

  @override
  Future<Either<Failure, ListResponse<PublicTradeItem>>> getTradeList() async {
    return executeRequest(() => _apiService.getPublicTradeList());
  }

  @override
  Future<Either<Failure, PublicDailyStatus>> getPublicDailyStatus() {
    return executeRequest(() => _apiService.getPublicDailyStatus());
  }
  @override
  Future<Either<Failure, PublicPlatformStatus>> getPublicPlatformStatus() {
    return executeRequest(() => _apiService.getPublicPlatformStatus());
  }


  @override
  Future<Either<Failure, ListResponse<PairProfitItem>>> getPublicPairProfitStats() async {
    return executeRequest(() => _apiService.getPublicPairProfitStats());
  }

  @override
  Future<Either<Failure, ListResponse<PairProfitItem>>> getAccountPairProfitStats() async {
    return executeRequest(() => _apiService.getAccountPairProfitStats());
  }

  @override
  Future<Either<Failure, ListResponse<PublicRankAccountItem>>> getPublicRankAccount(
      {String dateRang = "1W", String orderBy = "pnl", bool enabled = true}) {
    return executeRequest(
        () => _apiService.getPublicRankAccount(dateRang: dateRang, orderBy: orderBy, enabled: enabled));
  }

  @override
  Future<Either<Failure, ListResponse<PublicRankRebateItem>>> getPublicRankRebate(
      {String dateRang = "All", bool enabled = true}) {
    return executeRequest(() => _apiService.getPublicRankRebate(dateRang: dateRang, enabled: enabled));
  }

  @override
  Future<Either<Failure, ListResponse<PublicRankTradeItem>>> getPublicRankTrade(
      {String dateRang = "1W", String orderBy = "pnl", bool enabled = true}) {
    return executeRequest(() => _apiService.getPublicRankTrade(dateRang: dateRang, orderBy: orderBy, enabled: enabled));
  }

  @override
  Future<Either<Failure, ListResponse<PublicRankContestItem>>> getPublicRankContest() {
    return executeRequest(() => _apiService.getPublicRankContest());
  }

  @override
  Future<Either<Failure, ListResponse<PublicRankPositionItem>>> getPublicRankPosition(
      {String dateRang = "1W", String orderBy = "pnl", bool enabled = true}) {
    return executeRequest(() => _apiService.getPublicRankPosition(dateRang: dateRang, orderBy: orderBy, enabled: enabled));
  }

  @override
  Future<Either<Failure, TradingConfigs>> getTradingConfigs() async {
    return executeRequest(() => _apiService.getTradingConfigs());
  }

  @override
  Future<Either<Failure, ListResponse<HomePairsItem>>> getHomeParis() async {
    return executeRequest(() => _apiService.getHomePairs());
  }

  @override
  Future<Either<Failure, NoticesInfo>> getNotices() async {
    return executeRequest(() => _apiService.getNotices());
  }
}
