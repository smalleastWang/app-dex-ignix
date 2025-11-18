import 'dart:async';

import 'package:ignix/domain/public/entities/public_trade_item.dart';
import 'package:ignix/domain/public/usecase/get_trade_list_use_case.dart';
import 'package:ignix/service/global_service.dart';

class PublicTradeService {
  final GetTradeListUseCase _getTradeListUseCase;
  final GlobalService _globalService;

  final StreamController<List<PublicTradeItem>> tradeStream = StreamController<List<PublicTradeItem>>.broadcast();

  final List<PublicTradeItem> _cache = [];

  PublicTradeService(this._getTradeListUseCase, this._globalService);

  Future<void> initialize() async {
    await _fetchTradeList();
    _globalService.registerHeartbeatObserver<PublicTradeItem>(_updateTickerCache);
  }

  Future<void> reloadAllData() async {
    await _fetchTradeList();
  }

  _updateTickerCache(PublicTradeItem trade) {
    _cache.insert(0, trade);
    tradeStream.add(List<PublicTradeItem>.from(_cache));
  }

  Future<void> _fetchTradeList() async {
    final result = await _getTradeListUseCase.call(params: null);
    result.fold(
      (failure) {
        _cache.clear();
        tradeStream.add(List<PublicTradeItem>.from(_cache));
      },
      (tradeList) {
        _cache.clear();
        _cache.addAll(tradeList);
        tradeStream.add(List<PublicTradeItem>.from(_cache));
      },
    );
  }

  List<PublicTradeItem> getCache() => List<PublicTradeItem>.from(_cache);
}
