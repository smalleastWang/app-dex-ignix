import 'dart:async';

import 'package:ignix/core/network/socket/websocket_manager.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/position_mode_utils.dart';
import 'package:ignix/core/utils/position_type_utils.dart';
import 'package:ignix/data/base/page_params.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:ignix/domain/user/usecase/get_position_use_case.dart';
import 'package:ignix/service/websocket_dispatch_service.dart';
import 'package:collection/collection.dart';

class AccountPositionService {
  final GetPositionUseCase _getPositionUseCase;
  final WebsocketDispatchService _websocketDispatchService;

  final StreamController<List<PositionItem>> _positionStream = StreamController<List<PositionItem>>.broadcast();
  final StreamController<PositionItem> _singlePositionStream = StreamController<PositionItem>.broadcast();
  final StreamController<List<PositionItem>> _positionWhenSocketStateChangeStream =
      StreamController<List<PositionItem>>.broadcast();

  Stream<List<PositionItem>> getPositionsStream() => _positionStream.stream;
  Stream<PositionItem> getSinglePositionStream() => _singlePositionStream.stream;
  Stream<List<PositionItem>> getPositionWhenSocketStateChangeStream() => _positionWhenSocketStateChangeStream.stream;

  final List<PositionItem> _cache = [];

  AccountPositionService(this._getPositionUseCase, this._websocketDispatchService);

  Future<void> initialize() async {
    await _fetchPositionListAndPublish();
    _websocketDispatchService.getPositionStream().listen(_updatePositionCache);
    _websocketDispatchService.getWebsocketStateStream().listen((state) {
      if (state == WebSocketState.connected) {
        _fetchPositionListAndPublish(isFromSocketStateChange: true);
      }
    });
  }

  Future<void> _fetchPositionListAndPublish({bool isFromSocketStateChange = false}) async {
    (await _getPositionUseCase.call(params: PageParams(pageNumber: 1, pageSize: 100))).fold(
      (failure) {},
      (response) {
        _cache.clear();
        _cache.addAll(response.data ?? []);
        _positionStream.add(List<PositionItem>.from(_cache));

        if (isFromSocketStateChange) {
          _positionWhenSocketStateChangeStream.add(List<PositionItem>.from(_cache));
        }
      },
    );
  }

  _updatePositionCache(PositionItem positionItem) async {
    _singlePositionStream.add(positionItem);
    _mergeNewPositionToCache(positionItem);
    Future.delayed(const Duration(milliseconds: 2000), () {
      _fetchPositionListAndPublish();
    });
  }

  void _mergeNewPositionToCache(PositionItem positionItem) {
    if (positionItem.isClosed) {
      _cache.removeWhere((item) => item.id == positionItem.id);
    } else {
      final index = _cache.indexWhere((item) => item.id == positionItem.id);
      if (index != -1) {
        _cache[index] = positionItem;
      } else {
        _cache.insert(0, positionItem);
      }
    }
  }

  List<PositionItem> getPositionByPairId(String pairId) {
    return _cache.where((item) => item.pairId == pairId).toList();
  }

  bool hasTwoWayPositionByPairId(String pairId) {
    return hasLongPosition(pairId) && hasShortPosition(pairId);
  }

  bool hasShortPosition(String pairId) {
    return getPositionByPairId(pairId).map((item) => OrderWayUtils.convert(item.side)).contains(OrderWay.openShort);
  }

  bool hasLongPosition(String pairId) {
    return getPositionByPairId(pairId).map((item) => OrderWayUtils.convert(item.side)).contains(OrderWay.openLong);
  }

  String getPositionSize(String pairId, OrderWay orderWay) {
    final positionsByOrderWay =
        getPositionByPairId(pairId).where((item) => OrderWayUtils.convert(item.side) == orderWay).toList();
    final positionsSize = positionsByOrderWay.map((item) => item.holdSize ?? "0");

    String positionsTotalSize = "0";
    for (var positionSize in positionsSize) {
      positionsTotalSize = NumberUtils.add(positionSize, positionsTotalSize);
    }
    return positionsTotalSize;
  }

  Future<void> forceRefresh() async {
    await _fetchPositionListAndPublish();
  }

  PositionItem? getPositionById(String positionId) {
    return _cache.singleWhereOrNull((item) => item.id == positionId);
  }

  List<PositionItem> getCache() => _cache;

  clear() {
    _cache.clear();
    _positionStream.add(List<PositionItem>.from(_cache));
  }

  bool hasPnlFeeModePosition() {
    return _cache.any((item) => FeeModeUtils.isProfitShare(FeeModeUtils.convert(item.feeMode)));
  }

  bool hasFlatFeeModePosition() {
    return _cache.any((item) => FeeModeUtils.isFlat(FeeModeUtils.convert(item.feeMode)));
  }

  bool hasHedgePositions() {
    return _cache.any((item) => PositionModeUtils.isHedge(PositionModeUtils.convert(item.positionMode)));
  }

  List<PositionItem> getHedgePositions() {
    return _cache.where((item) => PositionModeUtils.isHedge(PositionModeUtils.convert(item.positionMode))).toList();
  }

  bool hasOneWayPositions() {
    return _cache.any((item) => PositionModeUtils.isOneWay(PositionModeUtils.convert(item.positionMode)));
  }

  List<PositionItem> getOneWayPositions() {
    return _cache.where((item) => PositionModeUtils.isOneWay(PositionModeUtils.convert(item.positionMode))).toList();
  }

  bool hasAtomicPositions() {
    return _cache.any((item) => PositionModeUtils.isAtomic(PositionModeUtils.convert(item.positionMode)));
  }

  List<PositionItem> getAtomicPositions() {
    return _cache.where((item) => PositionModeUtils.isAtomic(PositionModeUtils.convert(item.positionMode))).toList();
  }

  bool hasIsolatedPosition() {
    return _cache.any((item) => PositionTypeUtils.isIsolated(PositionTypeUtils.convert(item.marginType)));
  }

  bool hasCrossPosition() {
    return _cache.any((item) => PositionTypeUtils.isCross(PositionTypeUtils.convert(item.marginType)));
  }
}
