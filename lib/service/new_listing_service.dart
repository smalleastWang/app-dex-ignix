import 'dart:async';

import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/pool/usecase/get_pool_pair_new_listing_list_use_case.dart';
import 'package:iginx/domain/shared/entities/simple_ticker.dart';
import 'package:iginx/service/global_service.dart';
import 'package:dartz/dartz.dart';

class NewListingsService {
  final GetPoolPairNewListingListUseCase _getNewListingListUseCase;
  final GlobalService _globalService;

  final StreamController<List<PairListItem>> newListingStream = StreamController<List<PairListItem>>.broadcast();

  final List<PairListItem> _cache = [];
  List<PairListItem> _search = [];
  bool _isSearch = false;
  bool _isFetching = false;
  int index = 0;

  NewListingsService(this._getNewListingListUseCase, this._globalService);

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

    newListingStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
  }

  Future<void> reloadAllData() async {
    _isFetching = false;
    index = 0;
    await _fetchNewListingList();
  }

  _updateTickerCache(Map<String, SimpleTicker> tickers) async {
    if (_cache.isEmpty) await _fetchNewListingList();
    _mergeData(tickers);
    newListingStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
  }

  Future<void> _fetchNewListingList() async {
    if (_isFetching) return;

    _isFetching = true;
    final result = await _getNewListingListUseCase.call(params: null);

    _cache.clear();
    if (result is Left<Failure, List<PairListItem>>) {
      index++;
      _isFetching = index > 2;
      newListingStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
      return;
    }

    final newListingList = (result as Right<Failure, List<PairListItem>>).value;
    _cache.addAll(newListingList);
    newListingStream.add(List<PairListItem>.from(_isSearch ? _search : _cache));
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
}
