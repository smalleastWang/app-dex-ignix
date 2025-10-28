import 'package:freezed_annotation/freezed_annotation.dart';

part 'coin_chain_item.freezed.dart';
part 'coin_chain_item.g.dart';

@freezed
abstract class CoinChainItem with _$CoinChainItem {
  const factory CoinChainItem({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'address') String? address,
  }) = _CoinChainItem;

  factory CoinChainItem.fromJson(Map<String, Object?> json) => _$CoinChainItemFromJson(json);
}
