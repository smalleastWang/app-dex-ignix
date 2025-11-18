import 'package:ignix/domain/transfer/entities/coin_chain_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_deposit_event.freezed.dart';

@freezed
abstract class ProfileDepositEvent with _$ProfileDepositEvent {
  const factory ProfileDepositEvent.initialize({required String coinCode}) = Initialize;

  const factory ProfileDepositEvent.selected({required CoinChainItem value}) = SelectedOfCoinChain;

  const factory ProfileDepositEvent.copyAddress({required bool isCopyAddress}) = CopyAddress;

  const factory ProfileDepositEvent.getDepositWallet({required CoinChainItem chain}) = GetDepositWallet;
}
