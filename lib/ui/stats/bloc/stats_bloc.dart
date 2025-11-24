import 'dart:async';

import 'package:ignix/domain/public/usecase/get_daily_status_use_case.dart';
import 'package:ignix/domain/public/usecase/get_pair_profit_use_case.dart';
import 'package:ignix/domain/public/usecase/get_platform_status_use_case.dart';
import 'package:ignix/ui/stats/bloc/stats_event.dart';
import 'package:ignix/ui/stats/bloc/stats_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StatsBloc extends Bloc<StatsEvent, StatsState> {
  final GetDailyStatusUseCase _getDailyStatusUseCase;
  final GetPlatformStatusUseCase _getPlatformStatusUseCase;
  final GetPairProfitUseCase _getPairProfitUseCase;

  StatsBloc(
    this._getDailyStatusUseCase,
    this._getPlatformStatusUseCase,
    this._getPairProfitUseCase,
  ) : super(StatsState()) {
    on<StatsInitial>(_onStatsInitial);
    on<GetDailyStatus>(_onGetDailyStatus);
    on<GetPlatformStatus>(_onGetPlatformStatus);
    on<GetPublicPairProfitStats>(_onGetPublicPairProfitStats);
    on<GetAccountPairProfitStats>(_onGetAccountPairProfitStats);

    add(StatsInitial());
  }

  Future<void> _onStatsInitial(StatsInitial event, Emitter<StatsState> emit) async {
    final resp = await _getDailyStatusUseCase.call(params: null);
    resp.fold(
      (failure) {},
      (success) => emit(state.copyWith(dailyStatus: success)),
    );
  }

  Future<void> _onGetDailyStatus(GetDailyStatus event, Emitter<StatsState> emit) async {
    final resp = await _getDailyStatusUseCase.call(params: null);
    resp.fold(
      (failure) {},
      (success) => emit(state.copyWith(dailyStatus: success)),
    );
  }
  Future<void> _onGetPlatformStatus(GetPlatformStatus event, Emitter<StatsState> emit) async {
    final resp = await _getPlatformStatusUseCase.call(params: null);
    resp.fold(
      (failure) {},
      (success) => emit(state.copyWith(platformStatus: success)),
    );
  }

  Future<void> _onGetPublicPairProfitStats(GetPublicPairProfitStats event, Emitter<StatsState> emit) async {
    emit(state.copyWith(hasLoadingPairsProfitPublic: true));
    final resp = await _getPairProfitUseCase.call(params: true);
    resp.fold(
      (failure) => emit(state.copyWith(hasLoadingPairsProfitPublic: false)),
      (success) => emit(state.copyWith(pairProfitPublicList: success.list ?? [], platformTotalFeeSaved: success.totalFeeSaved ?? "", hasLoadingPairsProfitPublic: false)),
    );
  }

  Future<void> _onGetAccountPairProfitStats(GetAccountPairProfitStats event, Emitter<StatsState> emit) async {
    emit(state.copyWith(hasLoadingPairsProfitAccount: true));
    final resp = await _getPairProfitUseCase.call(params: false);
    resp.fold(
      (failure) => emit(state.copyWith(hasLoadingPairsProfitAccount: false)),
      (success) => emit(state.copyWith(pairProfitAccountList: success.list ?? [], myTotalFeeSaved: success.totalFeeSaved ?? "", hasLoadingPairsProfitAccount: false)),
    );
  }
}
