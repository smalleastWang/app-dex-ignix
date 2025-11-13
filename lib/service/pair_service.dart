import 'dart:async';

import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/pool/usecase/get_pair_list_use_case.dart';
import 'package:iginx/domain/shared/entities/simple_ticker.dart';
import 'package:iginx/service/global_service.dart';
import 'package:dartz/dartz.dart';

class PairService {
  final GetPairListUseCase _getPairListUseCase;
  final GlobalService _globalService;

  final StreamController<List<PairListItem>> pairStream = StreamController<List<PairListItem>>.broadcast();
  Stream<List<PairListItem>> getPairStream() => pairStream.stream;

  final List<PairListItem> _cache = [];
  List<PairListItem> _search = [];
  bool _isSearch = false;
  bool _isFetching = false;
  int index = 0;

  PairService(this._getPairListUseCase, this._globalService);

  Future<void> initialize() async {
    await reloadAllData();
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

    pairStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
  }

  Future<void> reloadAllData() async {
    _isFetching = false;
    index = 0;
    await _fetchPairList();
  }

  _updateTickerCache(Map<String, SimpleTicker> tickers) async {
    if (_cache.isEmpty) await _fetchPairList();
    _mergeData(tickers);
    pairStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
  }

  Future<void> _fetchPairList() async {
    if (_isFetching) return;

    _isFetching = true;
    final result = await _getPairListUseCase.call(params: null);

    _cache.clear();
    if (result is Left<Failure, List<PairListItem>>) {
      index++;
      _isFetching = index > 2;
      pairStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
      return;
    }

    final pairList = (result as Right<Failure, List<PairListItem>>).value;
    _cache.addAll(pairList);
    pairStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
  }

  void _mergeData(Map<String, SimpleTicker> tickers) {
    for (int i = 0; i < _cache.length; i++) {
      final newData = tickers[_cache[i].pairId];
      if (newData != null) {
        final currentMaxLeverage = _cache[i].maxLeverage;
        final newMaxLeverage = newData.config?.leverage != null && newData.config?.leverage != 0
            ? newData.config?.leverage
            : currentMaxLeverage;
        _cache[i] = _cache[i].copyWith(price: newData.p1, c: newData.c, ff: newData.ff, maxLeverage: newMaxLeverage);
      }
    }

    for (int i = 0; i < _search.length; i++) {
      final newData = tickers[_search[i].pairId];
      if (newData != null) {
        final currentMaxLeverage = _cache[i].maxLeverage;
        final newMaxLeverage = newData.config?.leverage != null && newData.config?.leverage != 0
            ? newData.config?.leverage
            : currentMaxLeverage;
        _cache[i] = _cache[i].copyWith(price: newData.p1, c: newData.c, ff: newData.ff, maxLeverage: newMaxLeverage);
        _search[i] = _search[i].copyWith(price: newData.p1, c: newData.c, ff: newData.ff);
      }
    }
  }

  PairListItem? queryByPairId(String? pairId) {
    return _cache.where((item) => item.pairId == pairId).firstOrNull;
  }

  List<PairListItem> getCache() => List<PairListItem>.from(_cache);
}
