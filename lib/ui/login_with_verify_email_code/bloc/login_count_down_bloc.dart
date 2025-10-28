import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_count_down_event.dart';
import 'login_count_down_state.dart';

class LoginCountDownBloc extends Bloc<LoginCountDownEvent, LoginCountDownState> {
  static const int _countdownDuration = 60;

  LoginCountDownBloc() : super(const LoginCountDownState()) {
    on<StartCountdown>(_onStartCountdown);
  }

  Future<void> _onStartCountdown(StartCountdown event, Emitter<LoginCountDownState> emit) async {
    var currentSeconds = _countdownDuration;
    emit(state.copyWith(seconds: currentSeconds));

    while (currentSeconds > 0 && !emit.isDone) {
      await Future.delayed(const Duration(seconds: 1));
      currentSeconds--;
      emit(state.copyWith(seconds: currentSeconds));
    }
  }
}
