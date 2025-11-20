import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/domain/transfer/entities/public_coin_item.dart';
import 'package:ignix/domain/transfer/req/deposit_submit_req.dart';
import 'package:ignix/domain/transfer/req/transfer_action_type.dart';
import 'package:ignix/domain/transfer/usecase/deposit_submit_use_case.dart';
import 'package:ignix/domain/transfer/usecase/get_coin_chain_list_use_case.dart';
import 'package:ignix/service/coin_service.dart';
import 'package:ignix/ui/profile_deposit/bloc/profile_deposit_event.dart';
import 'package:ignix/ui/profile_deposit/bloc/profile_deposit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileDepositBloc extends Bloc<ProfileDepositEvent, ProfileDepositState> {
  final GetCoinChainListUseCase _getCoinChainListUseCase;
  final DepositSubmitUseCase _depositSubmitUseCase;

  ProfileDepositBloc(
    this._getCoinChainListUseCase,
    this._depositSubmitUseCase,
  ) : super(const ProfileDepositState()) {
    on<Initialize>(_onInitialize);
    on<SelectedOfCoinChain>(_onSelectedOfCoinChain);
    on<CopyAddress>(_onCopyAddress);
    on<GetDepositWallet>(_onGetDepositWallet);
  }

  Future<void> _onInitialize(Initialize event, Emitter<ProfileDepositState> emit) async {
    PublicCoinItem? coinItem = getIt<CoinService>().getCoinByCode(event.coinCode);
    if (coinItem != null) {
      emit(state.copyWith(coinName: coinItem.tokenName ?? "", minDeposit: coinItem.minDeposit));
    }

    final params = CoinChainParams(action: TransferActionType.deposit, coinCode: event.coinCode);
    final resp = await _getCoinChainListUseCase.call(params: params);
    resp.fold(
      (failure) => emit(state.copyWith(failureMessage: failure.message)),
      (data) {
        final chainList = data.where((chain) => Env.chainIds.contains(chain.id)).toList();
        return emit(state.copyWith(coinCode: event.coinCode, chainList: chainList));
      },
    );
  }

  Future<void> _onSelectedOfCoinChain(SelectedOfCoinChain event, Emitter<ProfileDepositState> emit) async {
    emit(state.copyWith(chain: event.value));
  }

  Future<void> _onCopyAddress(CopyAddress event, Emitter<ProfileDepositState> emit) async {
    emit(state.copyWith(isCopyAddress: event.isCopyAddress));
  }

  Future<void> _onGetDepositWallet(GetDepositWallet event, Emitter<ProfileDepositState> emit) async {
    emit(state.copyWith(hasLoading: true));

    final req = ChainCoinReq(chainId: event.chain.id ?? 0, coinCode: state.coinCode);
    final params = DepositSubmitReq(list: [req]);
    final resp = await _depositSubmitUseCase.call(params: params);
    resp.fold(
      (failure) => emit(state.copyWith(hasLoading: false, failureMessage: failure.message)),
      (success) {
        emit(state.copyWith(depositWallet: success.first, hasLoading: false));
        add(ProfileDepositEvent.selected(value: event.chain));
      },
    );
  }
}
