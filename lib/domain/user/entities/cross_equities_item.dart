import 'package:freezed_annotation/freezed_annotation.dart';

part 'cross_equities_item.freezed.dart';
part 'cross_equities_item.g.dart';

@freezed
abstract class CrossEquitiesItem with _$CrossEquitiesItem {
  const factory CrossEquitiesItem({
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'cross_equity') String? crossEquity,
    @JsonKey(name: 'cross_leverage') String? crossLeverage,
    @JsonKey(name: 'cross_unpnl') String? crossUnpnl,
    @JsonKey(name: 'cross_health') String? crossHealth,
  }) = _CrossEquitiesItem;

  factory CrossEquitiesItem.fromJson(Map<String, Object?> json) => _$CrossEquitiesItemFromJson(json);
}
