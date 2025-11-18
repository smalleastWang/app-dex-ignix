import 'dart:async';

import 'package:ignix/domain/shared/entities/user_asset_form_web_socket.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:ignix/domain/user/usecase/get_user_assets_use_case.dart';
import 'package:ignix/service/websocket_dispatch_service.dart';

class UserAssetsService {
  final GetUserAssetsUseCase _getUserAssetsUseCase;
  final WebsocketDispatchService _websocketDispatchService;

  final StreamController<UserAssets> userAssetStream = StreamController<UserAssets>.broadcast();

  Stream<UserAssets> getUserAssetsStream() => userAssetStream.stream;

  UserAssets _cache = UserAssets();

  UserAssetsService(this._getUserAssetsUseCase, this._websocketDispatchService);

  Future<void> initialize() async {
    _websocketDispatchService.getAssetStream().listen(_updateAssetsCache);
  }

  _updateAssetsCache(UserAssetFormWebSocket asset) async {
    await _fetchUserAssets();
    Future.delayed(const Duration(milliseconds: 5000), () => _fetchUserAssets());
  }

  Future<void> _fetchUserAssets() async {
    final result = await _getUserAssetsUseCase.call(params: null);
    result.fold(
      (failure) {},
      (assets) {
        _cache = assets;
        userAssetStream.add(_cache);
      },
    );
  }

  forceRefreshCache() async {
    await _fetchUserAssets();
  }

  UserAssets getUserAssets() => _cache;

  UserAssetsItem? getUserAssetItemByCoinCode(String coinCode) {
    return (_cache.list ?? []).where((item) => item.coinCode == coinCode).toList().firstOrNull;
  }

  clear() {
    _cache = UserAssets();
    userAssetStream.add(_cache);
  }
}
