import 'package:ignix/domain/transfer/entities/coin_chain_item.dart';
import 'package:ignix/domain/transfer/entities/withdraw_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_withdraw_data_state.freezed.dart';

@freezed
abstract class ProfileWithdrawDataState with _$ProfileWithdrawDataState {
  const factory ProfileWithdrawDataState({
    @Default("") String coinCode,
    @Default("") String coinName,
    @Default("") String coinAddress,
    CoinChainItem? chain,
    WithdrawData? withdrawData,
    @Default([]) List<CoinChainItem> chainList,
  }) = _ProfileWithdrawDataState;
}
