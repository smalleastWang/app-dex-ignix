import 'package:ignix/domain/user/usecase/login_use_case.dart';
import 'package:ignix/domain/user/usecase/nonce_for_login_use_case.dart';
import 'package:ignix/domain/user/usecase/save_has_seen_welcome_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_token_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'welcome_event.dart';
import 'welcome_state.dart';

class WelcomeBloc extends Bloc<WelcomeEvent, WelcomeState> {
  final NonceForLoginUseCase _nonceForLoginUseCase;
  final LoginUseCase _loginUseCase;
  final SaveUserTokenUseCase _saveUserTokenUseCase;
  final SaveHasSeenWelcomeUseCase _saveHasSeenWelcomeUseCase;

  WelcomeBloc(
    this._nonceForLoginUseCase,
    this._loginUseCase,
    this._saveUserTokenUseCase,
    this._saveHasSeenWelcomeUseCase,
  ) : super(const WelcomeState()) {
    on<Initialize>(_onInitialize);
    on<Nonce>(_onNonce);
    on<Login>(_onLogin);
    on<LoginSuccess>(_onLoginSuccess);
    on<FailureMessage>(_onFailureMessage);

  }

  Future<void> _onInitialize(Initialize event, Emitter<WelcomeState> emit) async {}

  Future<void> _onNonce(Nonce event, Emitter<WelcomeState> emit) async {
    emit(state.copyWith(isLoading: true));
    final resp = await _nonceForLoginUseCase.call(params: event.address);
    resp.fold(
      (failure) => emit(state.copyWith(failureMessage: failure.message, isLoading: false)),
      (success) => emit(state.copyWith(failureMessage: null, nonce: success.nonce, isLoading: false)),
    );
  }

  Future<void> _onLogin(Login event, Emitter<WelcomeState> emit) async {
    emit(state.copyWith(isLoading: true));
    final resp = await _loginUseCase.call(
      params: LoginParams(
        isNonce: true,
        address: event.address,
        signature: event.signature,
      ),
    );

    resp.fold(
      (failure) => emit(state.copyWith(failureMessage: failure.message, isLoading: false)),
      (token) async {
        await _saveUserTokenUseCase.call(params: token);
        await _saveHasSeenWelcomeUseCase.call(params: true);
        if (!isClosed)  add(WelcomeEvent.loginSuccess());
      },
    );
  }

  Future<void> _onLoginSuccess(LoginSuccess event, Emitter<WelcomeState> emit) async {
      emit(state.copyWith(failureMessage: null, nonce: null, isLoading: false));
  }

  Future<void> _onFailureMessage(FailureMessage event, Emitter<WelcomeState> emit) async {
    emit(state.copyWith(failureMessage: event.failureMessage, nonce: null, isLoading: false));
  }

}
