import 'dart:convert';

import 'package:iginx/core/constants.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/local_storage/preference_helper.dart';
import 'package:iginx/core/utils/network_utils.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/data/pool/sources/pool_api_service.dart';
import 'package:iginx/domain/pool/entities/collateral_list_item.dart';
import 'package:iginx/domain/pool/entities/pair_config.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';
import 'package:dartz/dartz.dart';

class PoolRepositoryImpl implements PoolRepository {
  final PreferenceHelper _helper;
  final PoolApiService _apiService;

  PoolRepositoryImpl({
    required PreferenceHelper helper,
    required PoolApiService apiService,
  })  : _helper = helper,
        _apiService = apiService;

  @override
  Future<Either<Failure, List<PairListItem>>> getPairList() async {
    return executeRequest(() => _apiService.getPairListEx());
  }

  @override
  Future<Either<Failure, void>> clickSearchOfPair(String pairId) async {
    Map<String, String> params = {"pair_id": pairId};
    return executeRequest(() => _apiService.clickSearchOfPair(params: params));
  }

  @override
  Future<Either<Failure, PairConfig>> getPairConfig(String pairId) {
    return executeRequest(() => _apiService.getPairConfig(pairId));
  }

  @override
  Future<Either<Failure, List<CollateralListItem>>> getCollateralList(String pairId) async {
    return executeRequest(() => _apiService.getCollateralList(pairId));
  }

  @override
  Future<Either<Failure, List<PairListItem>>> getPoolPairList({int? pairType, int? pairTag}) async {
    final result = await executeRequest(() => _apiService.getPairList(pairType: pairType, pairTag: pairTag));
    result.fold((failure) {}, (success) {
      String jsonString = jsonEncode(success.map((e) => e.toJson()).toList());
      if (pairType == null && pairTag == null) {
        _helper.set(PreferenceKeys.poolPair, jsonString);
      }
    });
    return result;
  }

  /// 获取收藏列表
  /// @return
  @override
  Future<Either<Failure, List<String>>> getPoolPairFavoriteList() async {
    String? strJson = await _helper.get(PreferenceKeys.poolPairFavorite);
    if (strJson != null) {
      final List<dynamic> jsonList = jsonDecode(strJson);
      List<String> result = jsonList.cast<String>();
      return Right(result);
    }
    return Right([]);
  }

  @override
  Future<Either<Failure, bool>> changePairFavState({
    required String pairId,
    required bool isFav,
  }) async {
    try {
      final currentFavPairIdListJson = await _helper.get(PreferenceKeys.poolPairFavorite);

      List<String> currentFavPairIds = [];
      if (!currentFavPairIdListJson.isNullOrEmpty()) {
        final List<dynamic> jsonList = jsonDecode(currentFavPairIdListJson!);
        currentFavPairIds = jsonList.cast<String>();
      }

      if (isFav) {
        if (!currentFavPairIds.contains(pairId)) {
          currentFavPairIds.add(pairId);
        }
      } else {
        currentFavPairIds.remove(pairId);
      }

      String updatedJsonString = jsonEncode(currentFavPairIds);
      await _helper.set(PreferenceKeys.poolPairFavorite, updatedJsonString);

      return Right(isFav);
    } catch (error) {
      return Left(
        Failure.unknown(
          message: "Update fav state failed, pairId: $pairId, isFav: $isFav, error: $error",
        ),
      );
    }
  }

  @override
  Future<Either<Failure, bool>> getPairFavState({
    required String pairId,
  }) async {
    try {
      final currentFavPairIdListJson = await _helper.get(PreferenceKeys.poolPairFavorite);

      List<String> currentFavPairIds = [];
      if (!currentFavPairIdListJson.isNullOrEmpty()) {
        final List<dynamic> jsonList = jsonDecode(currentFavPairIdListJson!);
        currentFavPairIds = jsonList.cast<String>();
      }

      return Right(currentFavPairIds.contains(pairId));
    } catch (error) {
      return Left(Failure.unknown(message: "Get fav state failed, pairId: $pairId, error: $error"));
    }
  }

  @override
  Future<List<PairListItem>> getDiscoverSearchPopularList() async {
    String? strJson = await _helper.get(PreferenceKeys.poolPair);
    if (strJson != null) {
      final List<dynamic> jsonList = jsonDecode(strJson);
      return jsonList.map((item) => PairListItem.fromJson(item as Map<String, dynamic>)).toList();
    }
    return [];
  }

  @override
  Future<List<PairListItem>> searchDiscoverSearchHistory(String key) async {
    return [];
  }

  @override
  Future<List<String>> getDiscoverSearchHistory() async {
    String? history = await _helper.get(PreferenceKeys.discoverHistory);
    List<String> results = history?.split(", ").map((e) => e.trim()).toList() ?? [];
    return results.reversed.take(10).toList();
  }

  @override
  Future<void> deleteDiscoverSearchHistory() => _helper.delete(PreferenceKeys.discoverHistory);

  @override
  Future<void> saveDiscoverSearchHistory(String key) async {
    String? history = await _helper.get(PreferenceKeys.discoverHistory);
    List<String> results = history?.split(", ").map((e) => e.trim()).toList() ?? [];
    List<String> list = results.take(10).toList();
    list.remove(key);
    list.add(key);
    await _helper.set(PreferenceKeys.discoverHistory, list.join(", "));
  }

  @override
  Future<List<String>> getProfileSearchHistory() async {
    String? history = await _helper.get(PreferenceKeys.profileHistory);
    List<String> results = history?.split(", ").map((e) => e.trim()).toList() ?? [];
    return results.reversed.take(10).toList();
  }

  @override
  Future<void> deleteProfileSearchHistory() => _helper.delete(PreferenceKeys.profileHistory);

  @override
  Future<void> saveProfileSearchHistory(String key) async {
    String? history = await _helper.get(PreferenceKeys.profileHistory);
    List<String> results = history?.split(", ").map((e) => e.trim()).toList() ?? [];
    List<String> list = results.take(10).toList();
    list.remove(key);
    list.add(key);
    await _helper.set(PreferenceKeys.profileHistory, list.join(", "));
  }

  @override
  Future<bool> getInnovationConfirmAlert() async {
    return await _helper.getBool(PreferenceKeys.isInnovationConfirmAlert) ?? false;
  }

  @override
  Future<void> setInnovationConfirmAlert(bool isDontShowAgain) async {
    return _helper.set(PreferenceKeys.isInnovationConfirmAlert, isDontShowAgain);
  }

}
