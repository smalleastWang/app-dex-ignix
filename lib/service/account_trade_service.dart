import 'dart:async';

import 'package:iginx/core/network/socket/websocket_manager.dart';
import 'package:iginx/data/base/page_params.dart';
import 'package:iginx/domain/user/entities/open_order_item.dart';
import 'package:iginx/domain/user/usecase/get_open_order_use_case.dart';
import 'package:iginx/service/websocket_dispatch_service.dart';
import 'package:collection/collection.dart';

class AccountTradeService {
  final GetOpenOrderUseCase _getOpenOrderUseCase;
  final WebsocketDispatchService _websocketDispatchService;

  final StreamController<List<OpenOrderItem>> _tradeStream = StreamController<List<OpenOrderItem>>.broadcast();

  Stream<List<OpenOrderItem>> getTradeStream() => _tradeStream.stream;

  final List<OpenOrderItem> _cache = [];

  AccountTradeService(this._getOpenOrderUseCase, this._websocketDispatchService);

  Future<void> initialize() async {
    await _fetchTradeListAndPublish();
    _websocketDispatchService.getTradeStream().listen(_updateTradeCache);
    _websocketDispatchService.getWebsocketStateStream().listen((state) {
      if (state == WebSocketState.connected) {
        _fetchTradeListAndPublish();
      }
    });
  }

  Future<void> _fetchTradeListAndPublish() async {
    (await _getOpenOrderUseCase.call(params: PageParams(pageNumber: 1, pageSize: 100))).fold(
      (failure) {},
      (response) {
        _cache.clear();
        _cache.addAll(response.data ?? []);
        _tradeStream.add(List<OpenOrderItem>.from(_cache));
      },
    );
  }

  _updateTradeCache(OpenOrderItem openOrderItem) async {
    await _fetchTradeListAndPublish();
    Future.delayed(const Duration(milliseconds: 1000), () => _fetchTradeListAndPublish());
  }

  Future<void> forceRefresh() async => await _fetchTradeListAndPublish();

  OpenOrderItem? getOpenOrderById(String openOrderId) {
    return _cache.singleWhereOrNull((item) => item.id == openOrderId);
  }

  clear() {
    _cache.clear();
    _tradeStream.add(List<OpenOrderItem>.from(_cache));
  }
}
