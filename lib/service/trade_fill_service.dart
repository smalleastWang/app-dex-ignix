import 'dart:async';

import 'package:iginx/domain/user/entities/trade_fill_item.dart';
import 'package:iginx/service/websocket_dispatch_service.dart';

class TradeFillService {
  final WebsocketDispatchService _websocketDispatchService;

  final StreamController<TradeFillItem> _tradeFillStream = StreamController<TradeFillItem>.broadcast();

  Stream<TradeFillItem> getTradeFillStream() => _tradeFillStream.stream;

  TradeFillService(this._websocketDispatchService);

  Future<void> initialize() async {
    _websocketDispatchService.getTradeFillStream().listen(_updateTradeFillCache);
  }

  _updateTradeFillCache(TradeFillItem tradeFillItem) async {
    _tradeFillStream.add(tradeFillItem);
  }
}
