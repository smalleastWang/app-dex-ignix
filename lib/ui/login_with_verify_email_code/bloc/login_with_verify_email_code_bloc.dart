import 'dart:async';

import 'package:ignix/core/env.dart';
import 'package:ignix/domain/user/usecase/login_fixed_code_use_case.dart';
import 'package:ignix/domain/user/usecase/login_use_case.dart';
import 'package:ignix/domain/user/usecase/save_has_seen_welcome_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_token_use_case.dart';
import 'package:ignix/domain/user/usecase/send_email_verification_code_use_case.dart';
import 'package:ignix/domain/user/usecase/verify_email_code_use_case.dart';
import 'package:ignix/ui/login_with_verify_email_code/bloc/login_with_verify_email_code_event.dart';
import 'package:ignix/ui/login_with_verify_email_code/bloc/login_with_verify_email_code_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:privy_flutter/privy_flutter.dart';

class LoginWithVerifyEmailCodeBloc extends Bloc<LoginWithVerifyEmailCodeEvent, LoginWithVerifyEmailCodeState> {
  final SendEmailVerificationCodeUseCase _sendEmailVerificationCodeUseCase;
  final VerifyEmailCodeUseCase _verifyEmailCodeUseCase;
  final LoginUseCase _loginUseCase;
  final LoginFixedCodeUseCase _loginFixedCodeUseCase;
  final SaveUserTokenUseCase _saveUserTokenUseCase;
  final SaveHasSeenWelcomeUseCase _saveHasSeenWelcomeUseCase;

  LoginWithVerifyEmailCodeBloc(
    this._sendEmailVerificationCodeUseCase,
    this._verifyEmailCodeUseCase,
    this._loginUseCase,
    this._loginFixedCodeUseCase,
    this._saveUserTokenUseCase,
    this._saveHasSeenWelcomeUseCase,
  ) : super(LoginWithVerifyEmailCodeState.initial()) {
    on<Send>(_onSendEmail);
    on<Verify>(_onVerify);
  }

  FutureOr<void> _onSendEmail(Send event, Emitter<LoginWithVerifyEmailCodeState> emit) async {
    (await _sendEmailVerificationCodeUseCase.call(params: event.email)).fold(
      (failure) => emit(LoginWithVerifyEmailCodeState.sentEmailFailure()),
      (success) {
        emit(LoginWithVerifyEmailCodeState.sentCode(event.email));
      },
    );
  }

  FutureOr<void> _onVerify(Verify event, Emitter<LoginWithVerifyEmailCodeState> emit) async {
    emit(LoginWithVerifyEmailCodeState.verifying());

    if (event.email == Env.address) {
      final result = await _loginFixedCodeUseCase.call(params: null);

      await result.fold((failure) async {
        emit(LoginWithVerifyEmailCodeState.loginFailure(failure.message));
      }, (token) async {
        await _saveUserTokenUseCase.call(params: token);
        await _saveHasSeenWelcomeUseCase.call(params: true);
        emit(LoginWithVerifyEmailCodeState.loginSuccess());
      });
    } else {
      final verifyEmailCodeResult = await _verifyEmailCodeUseCase.call(
        params: VerifyEmailCodeParams(
          email: event.email,
          code: event.pin,
        ),
      );

      if (verifyEmailCodeResult.isLeft()) {
        emit(LoginWithVerifyEmailCodeState.verifyEmailFailure((verifyEmailCodeResult as Left<PrivyException, PrivyUser>).value.message));
        return;
      }

      final privyUser = (verifyEmailCodeResult as Right<PrivyException, PrivyUser>).value;
      final accessToken = await privyUser.getAccessToken();
      final identityToken = privyUser.identityToken;
      if (accessToken is Failure<String>) {
        emit(LoginWithVerifyEmailCodeState.loginFailure(accessToken.error.message));
        return;
      } else if ((accessToken as Success<String>).value.isEmpty) {
        emit(LoginWithVerifyEmailCodeState.loginFailure("PrivyIO accessToken is empty."));
        return;
      } else if (identityToken == null || identityToken.isEmpty) {
        emit(LoginWithVerifyEmailCodeState.loginFailure("PrivyIO identityToken is null or empty."));
        return;
      }

      final result = await _loginUseCase.call(
        params: LoginParams(
          isNonce: false,
          accessToken: accessToken.value,
          identityToken: identityToken,
          email: event.email,
        ),
      );

      await result.fold((failure) async {
        emit(LoginWithVerifyEmailCodeState.loginFailure(failure.message));
      }, (token) async {
        await _saveUserTokenUseCase.call(params: token);
        await _saveHasSeenWelcomeUseCase.call(params: true);
        emit(LoginWithVerifyEmailCodeState.loginSuccess());
      });
    }
  }
}
