import 'dart:async';

import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/domain/shared/usecase/refresh_websocket_user_token_use_case.dart';
import 'package:iginx/domain/user/entities/login_app_grant.dart';
import 'package:iginx/domain/user/usecase/apply_for_login_use_case.dart';
import 'package:iginx/domain/user/usecase/save_has_seen_welcome_use_case.dart';
import 'package:iginx/domain/user/usecase/save_user_token_use_case.dart';
import 'package:iginx/service/link_desktop_wallet_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

import 'link_desktop_wallet_event.dart';
import 'link_desktop_wallet_state.dart';

class LinkDesktopWalletBloc extends Bloc<LinkDesktopWalletEvent, LinkDesktopWalletState> {
  final ApplyForLoginUseCase _applyForLoginUseCase;
  final SaveUserTokenUseCase _saveUserTokenUseCase;
  final SaveHasSeenWelcomeUseCase _saveHasSeenWelcomeUseCase;
  final RefreshWebsocketUserTokenUseCase _refreshWebsocketUserTokenUseCase;

  LinkDesktopWalletService? _linkDesktopWalletService;
  StreamSubscription<LoginAppGrant>? _loginAppGrantSubscription;

  LinkDesktopWalletBloc(
    this._applyForLoginUseCase,
    this._saveUserTokenUseCase,
    this._saveHasSeenWelcomeUseCase,
    this._refreshWebsocketUserTokenUseCase,
  ) : super(LinkDesktopWalletState.initial()) {
    on<Initialize>(_onInitialize);
    on<Scan>(_onScan);
    on<LinkSuccess>(_onLinkSuccess);
    on<LinkFailure>(_onLinkFailure);
  }

  @override
  Future<void> close() {
    _loginAppGrantSubscription?.cancel();
    _linkDesktopWalletService?.unsubscribe();
    return super.close();
  }

  Future<void> _onInitialize(Initialize event, Emitter<LinkDesktopWalletState> emit) async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _onRequestCameraPermission(emit);
    });
  }

  Future<void> _onScan(Scan event, Emitter<LinkDesktopWalletState> emit) async {
    emit(LinkDesktopWalletState.linking());

    // 建立长链接
    _linkDesktopWalletService?.unsubscribe();
    _linkDesktopWalletService = getIt<LinkDesktopWalletService>(param1: event.code);
    await _linkDesktopWalletService?.initialize();

    _loginAppGrantSubscription?.cancel();
    _loginAppGrantSubscription = _linkDesktopWalletService?.getLoginAppGrantStream().listen((loginAppGrant) async {
      if (loginAppGrant.type == LoginAppGrantType.allow && loginAppGrant.token != null) {
        await _saveUserTokenUseCase.call(params: loginAppGrant.token!);
        await _saveHasSeenWelcomeUseCase.call(params: true);
        await _refreshWebsocketUserTokenUseCase.call(params: loginAppGrant.token!);
        add(LinkDesktopWalletEvent.linkSuccess());
      } else {
        add(LinkDesktopWalletEvent.linkFailure(message: "login deny"));
      }
    });

    await Future.delayed(const Duration(seconds: 1));
    // 发申请登录
    final resp = await _applyForLoginUseCase.call(params: event.code);
    resp.fold(
      (failure) => emit(LinkDesktopWalletState.failure(failure.message)),
      (success) => emit(LinkDesktopWalletState.waiting()),
    );
  }

  Future<void> _onLinkSuccess(LinkSuccess event, Emitter<LinkDesktopWalletState> emit) async {
    emit(LinkDesktopWalletState.loginSuccess());
  }

  Future<void> _onLinkFailure(LinkFailure event, Emitter<LinkDesktopWalletState> emit) async {
    emit(LinkDesktopWalletState.failure(event.message));
  }

  Future<void> _onRequestCameraPermission(Emitter<LinkDesktopWalletState> emit) async {
    PermissionStatus permission = await Permission.camera.status;
    if (permission.isPermanentlyDenied) {
      // openAppSettings();
      emit(LinkDesktopWalletState.permanentlyDenied());
    } else if (permission.isGranted) {
      emit(LinkDesktopWalletState.granted());
      emit(LinkDesktopWalletState.scanning());
    } else if (permission.isDenied) {
      PermissionStatus status = await Permission.camera.request();
      if (status.isGranted) {
        emit(LinkDesktopWalletState.granted());
        emit(LinkDesktopWalletState.scanning());
      } else if (status.isPermanentlyDenied) {
        emit(LinkDesktopWalletState.permanentlyDenied());
      } else {
        emit(LinkDesktopWalletState.denied());
      }
    }
  }
}
