import 'package:freezed_annotation/freezed_annotation.dart';

part 'cross_equity_item.freezed.dart';
part 'cross_equity_item.g.dart';

@freezed
abstract class CrossEquityItem with _$CrossEquityItem {
  const factory CrossEquityItem({
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'cross_equity') String? crossEquity,
    @JsonKey(name: 'cross_leverage') String? crossLeverage,
    @JsonKey(name: 'cross_unpnl') String? crossUnpnl,
    @JsonKey(name: 'cross_health') String? crossHealth,
    @JsonKey(name: 'cross_prices') List<CrossPrices>? crossPrices,
    @JsonKey(name: 'cross_available') String? crossAvailable,
    @JsonKey(name: 'isolated_available') String? isolatedAvailable,
  }) = _CrossEquityItem;

  factory CrossEquityItem.fromJson(Map<String, Object?> json) => _$CrossEquityItemFromJson(json);
}

@freezed
abstract class CrossPrices with _$CrossPrices {
  const factory CrossPrices({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'liq_price') String? liqPrice,
    @JsonKey(name: 'bkpt_price') String? bkptPrice,
    @JsonKey(name: 'margin_type') int? marginType,
    @JsonKey(name: 'mmr') String? mmr,
    @JsonKey(name: 'unpnl') String? unpnl,
    @JsonKey(name: 'unpnlUsd') String? unpnlUsd,
  }) = _CrossPrices;

  factory CrossPrices.fromJson(Map<String, Object?> json) => _$CrossPricesFromJson(json);
}
