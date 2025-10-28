import 'package:freezed_annotation/freezed_annotation.dart';

part 'public_coin_item.freezed.dart';
part 'public_coin_item.g.dart';

@freezed
abstract class PublicCoinItem with _$PublicCoinItem {
  const factory PublicCoinItem({
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'chain_id') int? chainId,
    @JsonKey(name: 'token_name') String? tokenName,
    @JsonKey(name: 'token_slug') String? tokenSlug,
    @JsonKey(name: 'token_address') String? tokenAddress,
    @JsonKey(name: 'chain_name') String? chainName,
    @JsonKey(name: 'logo') String? logo,
    @JsonKey(name: 'min_deposit') String? minDeposit,
  }) = _PublicCoinItem;

  factory PublicCoinItem.fromJson(Map<String, Object?> json) => _$PublicCoinItemFromJson(json);
}
