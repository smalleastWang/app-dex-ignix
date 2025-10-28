import 'package:freezed_annotation/freezed_annotation.dart';

part 'collateral_list_item.freezed.dart';
part 'collateral_list_item.g.dart';

@freezed
abstract class CollateralListItem with _$CollateralListItem {
  const factory CollateralListItem({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'pool_id') int? poolId,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'collateral_logo') String? collateralLogo,
    @JsonKey(name: 'balance') String? balance,
    @JsonKey(name: 'hair_cut') String? hairCut,
    @JsonKey(name: 'trade_pair_count') int? tradePairCount,
    @JsonKey(name: 'max_hold_volume') String? maxHoldVolume,
    @JsonKey(name: 'trader_max_hold_volume') String? traderMaxHoldVolume,
  }) = _CollateralListItem;

  factory CollateralListItem.fromJson(Map<String, Object?> json) => _$CollateralListItemFromJson(json);
}
