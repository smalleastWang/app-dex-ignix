import 'dart:async';

import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/pool/entities/collateral_list_item.dart';
import 'package:ignix/domain/pool/entities/pair_config.dart';
import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:dartz/dartz.dart';

abstract class PoolRepository {
  Future<Either<Failure, List<PairListItem>>> getPairList();

  Future<Either<Failure, void>> clickSearchOfPair(String pairId);

  Future<Either<Failure, PairConfig>> getPairConfig(String pairId);

  Future<Either<Failure, List<CollateralListItem>>> getCollateralList(String pairId);

  /// 成交排行
  /// @param pairType   0:默认交易对列表，1:热门搜索列表
  /// @param pair_tag   1 meme, (2，3....n 待定,后续如果有添加新的标签使用）
  /// @return
  Future<Either<Failure, List<PairListItem>>> getPoolPairList({int? pairType, int? pairTag});

  /// 获取成交排行收藏列表
  /// @return
  Future<Either<Failure, List<String>>> getPoolPairFavoriteList();

  Future<Either<Failure, bool>> changePairFavState({
    required String pairId,
    required bool isFav,
  });

  Future<Either<Failure, bool>> getPairFavState({required String pairId});

  Future<List<PairListItem>> getDiscoverSearchPopularList();

  Future<List<PairListItem>> searchDiscoverSearchHistory(String key);

  Future<List<String>> getDiscoverSearchHistory();

  Future<void> deleteDiscoverSearchHistory();

  Future<void> saveDiscoverSearchHistory(String key);

  Future<List<String>> getProfileSearchHistory();

  Future<void> deleteProfileSearchHistory();

  Future<void> saveProfileSearchHistory(String key);

  Future<bool> getInnovationConfirmAlert();

  Future<void> setInnovationConfirmAlert(bool isDontShowAgain);

}
