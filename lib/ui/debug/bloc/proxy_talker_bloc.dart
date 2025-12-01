import 'dart:async';

import 'package:ignix/ui/debug/bloc/proxy_talker_event.dart';
import 'package:ignix/ui/debug/bloc/proxy_talker_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProxyTalkerBloc extends Bloc<ProxyTalkerEvent, ProxyTalkerState> {

  ProxyTalkerBloc(
  ) : super(ProxyTalkerState()) {
    on<Initial>(_onInitial);
    on<SetProxy>(_setProxy);
    on<IsEnabled>(_isEnabled);
  }

  Future<void> _onInitial(Initial event, Emitter<ProxyTalkerState> emit) async {
    emit(state.copyWith(proxy: '', isEnabled: false));
  }

  Future<void> _setProxy(SetProxy event, Emitter<ProxyTalkerState> emit) async {
    emit(state.copyWith(proxy: event.proxy));
  }
  Future<void> _isEnabled(IsEnabled event, Emitter<ProxyTalkerState> emit) async {
    emit(state.copyWith(isEnabled: event.enabled));
  }
}
