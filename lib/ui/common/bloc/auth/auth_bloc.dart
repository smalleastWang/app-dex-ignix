import 'dart:async';

import 'package:iginx/domain/user/usecase/is_login_use_case.dart';
import 'package:iginx/ui/common/bloc/auth/auth_event.dart';
import 'package:iginx/ui/common/bloc/auth/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final IsLoginUseCase _isLoginUseCase;

  AuthBloc(
    this._isLoginUseCase,
  ) : super(const AuthState()) {
    on<LoadLoginStatus>(_onLoadLoginStatus);
    on<Login>(_onLogin);
    on<Logout>(_onLogout);
    on<TokenInvalid>(_onTokenInvalid);

    add(const LoadLoginStatus());
  }

  Future<void> _onLoadLoginStatus(
    LoadLoginStatus event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoggedIn: await _isLoginUseCase.call(params: null)));
  }

  Future<void> _onLogin(Login event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoggedIn: true));
  }

  Future<void> _onLogout(Logout event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoggedIn: false));
  }

  FutureOr<void> _onTokenInvalid(TokenInvalid event, Emitter<AuthState> emit) {
    emit(state.copyWith(isLoggedIn: false));
  }
}
