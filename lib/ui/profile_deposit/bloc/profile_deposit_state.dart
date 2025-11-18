import 'package:ignix/domain/transfer/entities/coin_chain_item.dart';
import 'package:ignix/domain/transfer/entities/deposit_wallet_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_deposit_state.freezed.dart';

@freezed
abstract class ProfileDepositState with _$ProfileDepositState {
  const factory ProfileDepositState({
    @Default("1") String coinCode,
    @Default([]) List<CoinChainItem> chainList,
    @Default(false) bool isCopyAddress,
    CoinChainItem? chain,
    DepositWalletItem? depositWallet,
    @Default("") String coinName,
    String? minDeposit,
    @Default(false) bool hasLoading,
    @Default(null) String? failureMessage,
  }) = _ProfileDepositState;
}