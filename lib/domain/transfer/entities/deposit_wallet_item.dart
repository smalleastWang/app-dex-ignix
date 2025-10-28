import 'package:freezed_annotation/freezed_annotation.dart';

part 'deposit_wallet_item.freezed.dart';
part 'deposit_wallet_item.g.dart';

@freezed
abstract class DepositWalletItem with _$DepositWalletItem {
  const factory DepositWalletItem({
    @JsonKey(name: 'chain_id') int? chainId,
    @JsonKey(name: 'account_id') int? accountId,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'comment') String? comment,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'coin_name') String? coinName,
  }) = _DepositWalletItem;

  factory DepositWalletItem.fromJson(Map<String, Object?> json) => _$DepositWalletItemFromJson(json);
}
