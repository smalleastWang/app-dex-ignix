import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/domain/transfer/req/transfer_action_type.dart';
import 'package:ignix/domain/transfer/usecase/get_coin_chain_list_use_case.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:ignix/service/user_assets_service.dart';
import 'package:ignix/ui/profile_withdraw/bloc/data/profile_withdraw_data_event.dart';
import 'package:ignix/ui/profile_withdraw/bloc/data/profile_withdraw_data_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileWithdrawDataBloc extends Bloc<ProfileWithdrawDataEvent, ProfileWithdrawDataState> {
  final GetCoinChainListUseCase _getCoinChainListUseCase;

  ProfileWithdrawDataBloc(
    this._getCoinChainListUseCase,
  ) : super(const ProfileWithdrawDataState()) {
    on<InitializeData>(_onInitialize);
    on<Upload>(_onUpload);
    on<UploadWithdrawParam>(_onUploadWithdrawParam);
    on<SelectedOfCoinChain>(_onSelectedOfCoinChain);
  }

  Future<void> _onInitialize(InitializeData event, Emitter<ProfileWithdrawDataState> emit) async {
    UserAssetsItem? item = getIt<UserAssetsService>().getUserAssetItemByCoinCode(event.coinCode);
    if (item != null) {
      emit(state.copyWith(
        coinCode: event.coinCode,
        coinName: item.coinName ?? "",
        coinAddress: item.coinAddress ?? "",
      ));
    }

    final params = CoinChainParams(action: TransferActionType.withdraw, coinCode: event.coinCode);
    (await _getCoinChainListUseCase.call(params: params)).fold(
      (failure) {},
      (success) => emit(state.copyWith(chainList: success)),
    );
  }

  Future<void> _onUpload(Upload event, Emitter<ProfileWithdrawDataState> emit) async {
    emit(state.copyWith(chainList: event.chainList));
  }

  Future<void> _onUploadWithdrawParam(UploadWithdrawParam event, Emitter<ProfileWithdrawDataState> emit) async {
    emit(state.copyWith(withdrawData: event.withdrawData));
  }

  Future<void> _onSelectedOfCoinChain(SelectedOfCoinChain event, Emitter<ProfileWithdrawDataState> emit) async {
    emit(state.copyWith(chain: event.coinChainItem));
  }
}
