import 'dart:async';

import 'package:ignix/core/env.dart';
import 'package:ignix/domain/user/usecase/send_email_verification_code_use_case.dart';
import 'package:ignix/ui/login_with_enter_email/bloc/login_with_enter_email_event.dart';
import 'package:ignix/ui/login_with_enter_email/bloc/login_with_enter_email_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginWithEnterEmailBloc extends Bloc<LoginWithEnterEmailEvent, LoginWithEnterEmailState> {
  final SendEmailVerificationCodeUseCase _sendEmailVerificationCodeUseCase;

  LoginWithEnterEmailBloc(
    this._sendEmailVerificationCodeUseCase,
  ) : super(LoginWithEnterEmailState.initial()) {
    on<Check>(_onValidateEmail);
    on<Send>(_onSendEmail);
  }

  Future<void> _onValidateEmail(LoginWithEnterEmailEvent event, Emitter<LoginWithEnterEmailState> emit) async {
    final trimmedEmail = event.email.trim();

    if (trimmedEmail.isEmpty) {
      emit(LoginWithEnterEmailState.invalidEmail());
    } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(trimmedEmail)) {
      emit(LoginWithEnterEmailState.invalidEmail());
    } else {
      emit(LoginWithEnterEmailState.validEmail(event.email));
    }
  }

  FutureOr<void> _onSendEmail(Send event, Emitter<LoginWithEnterEmailState> emit) async {
    if (event.email == Env.address) {
      emit(LoginWithEnterEmailState.sentCode(event.email));
    } else {
      (await _sendEmailVerificationCodeUseCase.call(params: event.email)).fold(
        (failure) => emit(LoginWithEnterEmailState.sentEmailFailure()),
        (success) => emit(LoginWithEnterEmailState.sentCode(event.email)),
      );
    }
  }
}
