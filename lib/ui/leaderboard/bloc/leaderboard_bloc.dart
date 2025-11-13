import 'dart:async';

import 'package:iginx/domain/public/usecase/get_rank_account_use_case.dart';
import 'package:iginx/domain/public/usecase/get_rank_contest_use_case.dart';
import 'package:iginx/domain/public/usecase/get_rank_position_use_case.dart';
import 'package:iginx/domain/public/usecase/get_rank_rebate_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'leaderboard_event.dart';
import 'leaderboard_state.dart';

class LeaderboardBloc extends Bloc<LeaderboardEvent, LeaderboardState> {
  final GetRankRebateUseCase _getRankRebateUseCase;
  final GetRankPositionUseCase _getRankPositionUseCase;
  final GetRankAccountUseCase _getRankAccountUseCase;
  final GetRankContestUseCase _getRankContestUseCase;

  LeaderboardBloc(
    this._getRankRebateUseCase,
    this._getRankPositionUseCase,
    this._getRankAccountUseCase,
    this._getRankContestUseCase,
  ) : super(LeaderboardState()) {
    on<StatsInitial>(_onStatsInitial);
    on<GetRankRebate>(_onGetRankRebate);
    on<GetRankContest>(_onGetRankContest);
    on<GetRankPosition>(_onGetRankPosition);
    on<GetRankAccount>(_onGetRankAccount);

    add(StatsInitial());
  }

  Future<void> _onStatsInitial(StatsInitial event, Emitter<LeaderboardState> emit) async {}

  Future<void> _onGetRankRebate(GetRankRebate event, Emitter<LeaderboardState> emit) async {
    emit(state.copyWith(hasLoadingRankRebateList: true));
    final resp = await _getRankRebateUseCase.call(params: null);
    resp.fold(
      (failure) => emit(state.copyWith(hasLoadingRankRebateList: false)),
      (success) => emit(state.copyWith(rankRebateList: success, hasLoadingRankRebateList: false)),
    );
  }

  Future<void> _onGetRankPosition(GetRankPosition event, Emitter<LeaderboardState> emit) async {
    // 1W、1D、7D、M1、All
    if (event.params.dateRang == "1D") {
      if (event.force == true || state.rankPositionListWith1D.isEmpty) {
        emit(state.copyWith(hasLoadingRankPositionListWith1D: true));
        final resp = await _getRankPositionUseCase.call(params: event.params);
        resp.fold(
          (failure) => emit(state.copyWith(hasLoadingRankPositionListWith1D: false)),
          (success) => emit(state.copyWith(rankPositionListWith1D: success, hasLoadingRankPositionListWith1D: false)),
        );
      }
    } else if (event.params.dateRang == "7D") {
      if (event.force == true || state.rankPositionListWith7D.isEmpty) {
        emit(state.copyWith(hasLoadingRankPositionListWith7D: true));
        final resp = await _getRankPositionUseCase.call(params: event.params);
        resp.fold(
          (failure) => emit(state.copyWith(hasLoadingRankPositionListWith7D: false)),
          (success) => emit(state.copyWith(rankPositionListWith7D: success, hasLoadingRankPositionListWith7D: false)),
        );
      }
    } else if (event.params.dateRang == "1M") {
      if (event.force == true || state.rankPositionListWith1M.isEmpty) {
        emit(state.copyWith(hasLoadingRankPositionListWith1M: true));
        final resp = await _getRankPositionUseCase.call(params: event.params);
        resp.fold(
          (failure) => emit(state.copyWith(hasLoadingRankPositionListWith1M: false)),
          (success) => emit(state.copyWith(rankPositionListWith1M: success, hasLoadingRankPositionListWith1M: false)),
        );
      }
    } else {
      if (event.force == true || state.rankPositionList.isEmpty) {
        emit(state.copyWith(hasLoadingRankPositionList: true));
        final resp = await _getRankPositionUseCase.call(params: event.params);
        resp.fold(
          (failure) => emit(state.copyWith(hasLoadingRankPositionList: false)),
          (success) => emit(state.copyWith(rankPositionList: success, hasLoadingRankPositionList: false)),
        );
      }
    }
  }

  Future<void> _onGetRankAccount(GetRankAccount event, Emitter<LeaderboardState> emit) async {
    if (event.params.dateRang == "1D") {
      if (event.force == true || state.rankAccountListWith1D.isEmpty) {
        emit(state.copyWith(hasLoadingRankAccountWith1D: true));
        final resp = await _getRankAccountUseCase.call(params: event.params);
        resp.fold(
          (failure) => emit(state.copyWith(hasLoadingRankAccountWith1D: false)),
          (success) => emit(state.copyWith(rankAccountListWith1D: success, hasLoadingRankAccountWith1D: false)),
        );
      }
    } else if (event.params.dateRang == "7D") {
      if (event.force == true || state.rankAccountListWith7D.isEmpty) {
        emit(state.copyWith(hasLoadingRankAccountWith7D: true));
        final resp = await _getRankAccountUseCase.call(params: event.params);
        resp.fold(
          (failure) => emit(state.copyWith(hasLoadingRankAccountWith7D: false)),
          (success) => emit(state.copyWith(rankAccountListWith7D: success, hasLoadingRankAccountWith7D: false)),
        );
      }
    } else if (event.params.dateRang == "1M") {
      if (event.force == true || state.rankAccountListWith1M.isEmpty) {
        emit(state.copyWith(hasLoadingRankAccountWith1M: true));
        final resp = await _getRankAccountUseCase.call(params: event.params);
        resp.fold(
          (failure) => emit(state.copyWith(hasLoadingRankAccountWith1M: false)),
          (success) => emit(state.copyWith(rankAccountListWith1M: success, hasLoadingRankAccountWith1M: false)),
        );
      }
    } else {
      if (event.force == true || state.rankAccountList.isEmpty) {
        emit(state.copyWith(hasLoadingRankAccount: true));
        final resp = await _getRankAccountUseCase.call(params: event.params);
        resp.fold(
          (failure) => emit(state.copyWith(hasLoadingRankAccount: false)),
          (success) => emit(state.copyWith(rankAccountList: success, hasLoadingRankAccount: false)),
        );
      }
    }
  }

  Future<void> _onGetRankContest(GetRankContest event, Emitter<LeaderboardState> emit) async {
    emit(state.copyWith(hasLoadingRankContestList: true));
    final resp = await _getRankContestUseCase.call(params: null);
    resp.fold(
      (failure) => emit(state.copyWith(hasLoadingRankContestList: false)),
      (success) => emit(state.copyWith(rankContestList: success, hasLoadingRankContestList: false)),
    );
  }
}
