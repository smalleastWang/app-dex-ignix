import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/network/socket/websocket_manager_v1.dart';
import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/shared/repositories/websocket_repository.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:ignix/service/account_cross_equity_service.dart';
import 'package:ignix/service/account_position_service.dart';
import 'package:ignix/service/account_trade_service.dart';
import 'package:ignix/service/user_assets_service.dart';
import 'package:privy_flutter/privy_flutter.dart';

class LogoutUseCase extends UseCase<void, void> {
  final UserRepository _userRepository;
  final WebSocketRepository _webSocketRepository;
  final Privy _privy;
  final AccountPositionService _accountPositionService;
  final AccountTradeService _accountTradeService;
  final UserAssetsService _userAssetsService;
  final AccountCrossEquityService _accountCrossEquityService;

  LogoutUseCase(
    this._userRepository,
    this._webSocketRepository,
    this._privy,
    this._accountPositionService,
    this._accountTradeService,
    this._userAssetsService,
    this._accountCrossEquityService,
  );

  @override
  FutureOr<void> call({required void params}) async {
    await _userRepository.logout();
    await _webSocketRepository.refreshUserToken("");
    await getIt<WebsocketManagerV1>().refreshUserToken("");
    await _privy.logout();
    _accountPositionService.clear();
    _accountTradeService.clear();
    _userAssetsService.clear();
    _accountCrossEquityService.clear();
  }
}
