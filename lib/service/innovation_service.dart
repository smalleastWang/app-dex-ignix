import 'dart:async';

import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:ignix/domain/pool/usecase/get_pool_pair_innovation_list_use_case.dart';
import 'package:ignix/domain/shared/entities/simple_ticker.dart';
import 'package:ignix/service/global_service.dart';
import 'package:dartz/dartz.dart';

class InnovationService {
  final GetPoolPairInnovationListUseCase _getInnovationListUseCase;
  final GlobalService _globalService;

  final StreamController<List<PairListItem>> innovationStream = StreamController<List<PairListItem>>.broadcast();

  final List<PairListItem> _cache = [];
  List<PairListItem> _search = [];
  bool _isSearch = false;
  bool _isFetching = false;
  int index = 0;

  InnovationService(this._getInnovationListUseCase, this._globalService);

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

    innovationStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
  }

  Future<void> reloadAllData() async {
    _isFetching = false;
    index = 0;
    await _fetchPairList();
  }

  _updateTickerCache(Map<String, SimpleTicker> tickers) async {
    if (_cache.isEmpty) await _fetchPairList();
    _mergeData(tickers);
    innovationStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
  }

  Future<void> _fetchPairList() async {
    if (_isFetching) return;

    _isFetching = true;
    final result = await _getInnovationListUseCase.call(params: null);

    _cache.clear();
    if (result is Left<Failure, List<PairListItem>>) {
      index++;
      _isFetching = index > 2;
      innovationStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
      return;
    }

    final innovationList = (result as Right<Failure, List<PairListItem>>).value;
    _cache.addAll(innovationList);
    innovationStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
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

  bool isByPairId(String? pairId) {
    return _cache.where((item) => item.pairId == pairId).firstOrNull != null;
  }
}
