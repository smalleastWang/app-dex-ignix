import 'dart:async';

import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/pool/usecase/get_pool_pair_favorite_list_use_case.dart';
import 'package:iginx/domain/shared/entities/simple_ticker.dart';
import 'package:iginx/service/global_service.dart';
import 'package:iginx/service/pair_service.dart';

class FavoriteService {
  final GetPoolPairFavoriteListUseCase _getFavoriteListUseCase;
  final GlobalService _globalService;
  final PairService _pairService;

  final StreamController<List<PairListItem>> favoriteStream = StreamController<List<PairListItem>>.broadcast();

  final List<PairListItem> _cache = [];
  List<PairListItem> _search = [];
  bool _isSearch = false;
  bool isGetPairsCacheSuccess = false;

  FavoriteService(
    this._getFavoriteListUseCase,
    this._globalService,
    this._pairService,
  );

  Future<void> initialize() async {
    await _fetchFavPairList();
    _globalService.registerHeartbeatObserver<Map<String, SimpleTicker>>(_updateTickerCache);
  }

  void search(String? searchKey) {
    if (searchKey != null && searchKey.isNotEmpty) {
      final key = searchKey.toLowerCase();
      _isSearch = true;
      _search = _cache
          .where((item) =>
              item.baseToken?.toLowerCase().contains(key) == true ||
              item.baseTokenName?.toLowerCase().contains(key) == true)
          .toList();
    } else {
      _isSearch = false;
      _search = [];
    }
    favoriteStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
  }

  _updateTickerCache(Map<String, SimpleTicker> tickers) async {
    if (isGetPairsCacheSuccess) {
      _mergeData(tickers);
      favoriteStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
    } else {
      await _fetchFavPairList();
    }
  }

  Future<void> _fetchFavPairList() async {
    final pairsCache = _pairService.getCache();
    isGetPairsCacheSuccess = pairsCache.isNotEmpty;
    if (!isGetPairsCacheSuccess) return;

    (await _getFavoriteListUseCase.call(params: null)).fold(
      (l) => null,
      (favPairIdList) {
        _cache.clear();
        _cache.addAll(pairsCache.where((item) {
          return favPairIdList.contains(item.pairId);
        }).toList());
        favoriteStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
      },
    );
  }

  void _mergeData(Map<String, SimpleTicker> tickers) {
    for (int i = 0; i < _cache.length; i++) {
      final newData = tickers[_cache[i].pairId];
      if (newData != null) {
        _cache[i] = _cache[i].copyWith(price: newData.p1, c: newData.c);
      }
    }

    for (int i = 0; i < _search.length; i++) {
      final newData = tickers[_search[i].pairId];
      if (newData != null) {
        _search[i] = _search[i].copyWith(price: newData.p1, c: newData.c);
      }
    }
  }

  forceRefresh() async => _fetchFavPairList();
}
