import 'dart:async';

import 'package:ignix/domain/user/entities/cross_equity_item.dart';
import 'package:ignix/service/websocket_dispatch_service.dart';

class AccountCrossEquityService {
  final WebsocketDispatchService _websocketDispatchService;

  final StreamController<Map<String, CrossEquityItem>> _crossEquityStream =
      StreamController<Map<String, CrossEquityItem>>.broadcast();

  Stream<Map<String, CrossEquityItem>> getCrossEquityStream() => _crossEquityStream.stream;

  final Map<String, CrossEquityItem> _cache = {};

  AccountCrossEquityService(this._websocketDispatchService);

  Future<void> initialize() async {
    _websocketDispatchService.getCrossEquityStream().listen(_updateCrossEquityCache);
  }

  _updateCrossEquityCache(Map<String, CrossEquityItem> crossEquityItems) async {
    _cache.clear();
    _cache.addAll(crossEquityItems);
    _crossEquityStream.add(Map<String, CrossEquityItem>.from(_cache));
  }

  clear() {
    _cache.clear();
    _crossEquityStream.add({});
  }

  CrossEquityItem? getCrossEquityItem(String coinCode) {
    return _cache[coinCode];
  }
}
