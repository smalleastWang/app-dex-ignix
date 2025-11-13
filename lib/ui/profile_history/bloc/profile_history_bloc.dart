import 'package:iginx/domain/user/entities/assets_record_type.dart';
import 'package:iginx/domain/user/usecase/get_assets_record_by_actions_use_case.dart';
import 'package:iginx/domain/user/usecase/get_assets_record_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'profile_history_event.dart';
import 'profile_history_state.dart';

class ProfileHistoryBloc extends Bloc<ProfileHistoryEvent, ProfileHistoryState> {
  final GetAssetsRecordByActionsUseCase _getAssetsRecordByActionsUseCase;
  final GetAssetsRecordUseCase _getAssetsRecordUseCase;

  ProfileHistoryBloc(
    this._getAssetsRecordByActionsUseCase,
    this._getAssetsRecordUseCase,
  ) : super(const ProfileHistoryState()) {
    on<GetAssetRecordByActions>(_onGetAssetRecordByActions);
    on<GetAssetRecord>(_onGetAssetRecord);
  }

  Future<void> _onGetAssetRecordByActions(GetAssetRecordByActions event, Emitter<ProfileHistoryState> emit) async {
    if (event.type == AssetsRecordType.internalDeposit) {
      emit(state.copyWith(hasLoadingInternalDeposits: true));
      final resp = await _getAssetsRecordByActionsUseCase.call(params: [event.type]);
      resp.fold(
        (failure) => emit(state.copyWith(failureMessage: failure.message, hasLoadingInternalDeposits: false)),
        (success) => emit(state.copyWith(internalDeposits: success, hasLoadingInternalDeposits: false)),
      );
    } else if (event.type == AssetsRecordType.internalWithdraw) {
      emit(state.copyWith(hasLoadingInternalWithdraws: true));
      final resp = await _getAssetsRecordByActionsUseCase.call(params: [event.type]);
      resp.fold(
        (failure) => emit(state.copyWith(failureMessage: failure.message, hasLoadingInternalWithdraws: false)),
        (success) => emit(state.copyWith(internalWithdraws: success, hasLoadingInternalWithdraws: false)),
      );
    }
  }

  Future<void> _onGetAssetRecord(GetAssetRecord event, Emitter<ProfileHistoryState> emit) async {
    if (event.action == AssetsRecordType.deposit) {
      emit(state.copyWith(hasLoadingDeposits: true));
      final resp = await _getAssetsRecordUseCase.call(params: event.action);
      resp.fold(
        (failure) => emit(state.copyWith(failureMessage: failure.message, hasLoadingDeposits: false)),
        (success) => emit(state.copyWith(deposits: success, hasLoadingDeposits: false)),
      );
    } else if (event.action == AssetsRecordType.withdraw) {
      emit(state.copyWith(hasLoadingWithdraws: true));
      final resp = await _getAssetsRecordUseCase.call(params: event.action);
      resp.fold(
        (failure) => emit(state.copyWith(failureMessage: failure.message, hasLoadingWithdraws: false)),
        (success) => emit(state.copyWith(withdraws: success, hasLoadingWithdraws: false)),
      );
    }
  }
}
