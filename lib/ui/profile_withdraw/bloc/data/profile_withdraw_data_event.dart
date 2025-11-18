import 'package:ignix/domain/transfer/entities/coin_chain_item.dart';
import 'package:ignix/domain/transfer/entities/withdraw_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_withdraw_data_event.freezed.dart';

@freezed
abstract class ProfileWithdrawDataEvent with _$ProfileWithdrawDataEvent {
  const factory ProfileWithdrawDataEvent.initialize({
    required String coinCode,
  }) = InitializeData;

  const factory ProfileWithdrawDataEvent.upload({
    required List<CoinChainItem> chainList,
  }) = Upload;

  const factory ProfileWithdrawDataEvent.uploadWithdrawParam({
    required WithdrawData withdrawData,
  }) = UploadWithdrawParam;

  const factory ProfileWithdrawDataEvent.selected({
    required CoinChainItem coinChainItem,
  }) = SelectedOfCoinChain;
}
